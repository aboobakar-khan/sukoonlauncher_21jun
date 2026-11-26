#!/usr/bin/env python3
"""Prepare Seerah assets at development time using only Python's standard library.

The extracted SQLite is authoritative for this conversion, not evidence of
copyright permission or proof that it matches a published, authorized edition.
The default output is ignored build staging. Publication requires a separate
rights record bound to the exact source hash. No network or AI is used here.
"""
from __future__ import annotations

import argparse
import collections
import difflib
import hashlib
import html
from html.parser import HTMLParser
import json
import math
from pathlib import Path
import re
import sqlite3
import statistics
import sys
import time
import unicodedata
import zlib

SCHEMA_VERSION = 1
ASSET_PREFIX = 'assets/seerah/'
SPACE = re.compile(r'[\s\u00a0]+')
WORDS = re.compile(r"[^\W_]+(?:[’'\-][^\W_]+)*", re.UNICODE)


def compact(value):
    return json.dumps(value, ensure_ascii=False, separators=(',', ':'))


def sha256(value):
    return hashlib.sha256(value.encode('utf-8') if isinstance(value, str) else value).hexdigest()


def canonical_html(value):
    # The APK database stores escaped quotation marks *inside* text and tags.
    # Removing only slash-before-quote is a representation repair, not editing
    # punctuation, spelling, references, honorifics, or source wording.
    return re.sub(r'\\+(?=["\'])', '', value)


def normalized(value):
    return SPACE.sub(' ', value).strip()


def tokens(value):
    return normalized(value).split()


def search_terms(value):
    value = unicodedata.normalize('NFKD', value).casefold()
    value = ''.join(c for c in value if not unicodedata.combining(c))
    value = value.replace("'", '').replace('’', '')
    return set(re.findall(r'[^\W_]+', value, re.UNICODE))


class TextOracle(HTMLParser):
    """Independent visible-text extractor, used to detect conversion loss."""
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.parts = []

    def handle_data(self, data):
        self.parts.append(data)

    def handle_starttag(self, tag, attrs):
        if tag in {'p', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'li', 'br', 'dir', 'blockquote', 'td', 'tr'}:
            self.parts.append(' ')

    def handle_endtag(self, tag):
        if tag in {'p', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'li', 'dir', 'blockquote', 'td', 'tr'}:
            self.parts.append(' ')


def visible_text(source):
    parser = TextOracle()
    parser.feed(canonical_html(source))
    parser.close()
    return normalized(''.join(parser.parts))


def regex_visible_characters(source):
    # A second, independent path catches errors shared by block extraction and
    # the HTMLParser oracle. Ignore presentation whitespace, not punctuation.
    source = re.sub(r'<!--[\s\S]*?-->', '', canonical_html(source))
    return ''.join(html.unescape(re.sub(r'<[^>]+>', '', source)).split())


class SemanticConverter(HTMLParser):
    KNOWN = {'p', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'strong', 'b', 'em', 'i', 'u', 'sup', 'sub', 'a', 'span', 'br', 'ol', 'ul', 'li', 'blockquote', 'dir', 'div', 'table', 'td', 'tr', 'tbody', 'img', 'hr'}

    def __init__(self, topic_id):
        super().__init__(convert_charrefs=True)
        self.topic_id = topic_id
        self.frames = []
        self.lists = []
        self.runs = []
        self.blocks = []
        self.warnings = []
        self.metadata = {}
        self.tags = collections.Counter()
        self.presentation_empty_blocks = 0

    def style(self):
        style = {}
        for tag, attrs in self.frames:
            if tag in {'strong', 'b'}:
                style['bold'] = True
            if tag in {'em', 'i'}:
                style['italic'] = True
            if tag in {'sup', 'sub', 'u'}:
                # Preserved for native readers supporting these optional styles.
                style[{'sup': 'superscript', 'sub': 'subscript', 'u': 'underline'}[tag]] = True
            if tag == 'a' and attrs.get('href'):
                style['link'] = attrs['href']
        return style

    def classify(self, tag='p', attrs=None):
        attrs = attrs or {}
        frames = self.frames + [(tag, attrs)]
        result = {'type': 'paragraph'}
        if any('ayat' in (a.get('class') or '').lower().split() for _, a in frames):
            result['type'] = 'quran'
        elif any(t == 'blockquote' or 'hadith' in (a.get('class') or '').lower().split() for t, a in frames):
            result['type'] = 'quote'
        heading = next((t for t, _ in reversed(frames) if t in {'h1', 'h2', 'h3', 'h4', 'h5', 'h6'}), None)
        if heading:
            result = {'type': 'heading', 'level': int(heading[1])}
        if self.lists and any(t == 'li' for t, _ in frames):
            active = self.lists[-1]
            if result['type'] == 'paragraph':
                result['type'] = 'listItem'
            result['list'] = {'kind': active['kind'], 'depth': len(self.lists) - 1,
                              'index': active['index']}
            if active.get('marker'):
                result['list']['marker'] = active['marker']
            if active.get('emitted'):
                result['list']['continuation'] = True
        return result

    def add(self, value):
        style = self.style()
        if self.runs and self.runs[-1][1] == style:
            self.runs[-1] = (self.runs[-1][0] + value, style)
        else:
            self.runs.append((value, style))

    def flush(self):
        if not self.runs:
            return
        normalized_runs = []
        for value, style in self.runs:
            value = SPACE.sub(' ', value)
            if not normalized_runs:
                value = value.lstrip()
            elif normalized_runs[-1][0].endswith(' '):
                value = value.lstrip()
            if value:
                if normalized_runs and normalized_runs[-1][1] == style:
                    normalized_runs[-1] = (normalized_runs[-1][0] + value, style)
                else:
                    normalized_runs.append((value, style))
        if normalized_runs:
            value, style = normalized_runs[-1]
            normalized_runs[-1] = (value.rstrip(), style)
        normalized_runs = [(v, s) for v, s in normalized_runs if v]
        self.runs = []
        if not normalized_runs:
            self.presentation_empty_blocks += 1
            return
        text = ''.join(v for v, _ in normalized_runs)
        block = {'id': f'{self.topic_id}-p-{len(self.blocks)+1}',
                 **(self.metadata or self.classify()), 'text': text}
        if any(style for _, style in normalized_runs):
            block['spans'] = [{'text': value, **style} for value, style in normalized_runs]
        self.blocks.append(block)
        if self.lists and 'list' in block:
            self.lists[-1]['emitted'] = True

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        self.tags[tag] += 1
        if tag not in self.KNOWN:
            self.warnings.append({'kind': 'unsupported_tag', 'tag': tag, 'textPreserved': True})
        unknown_classes = sorted(set((attrs.get('class') or '').lower().split()) - {'ayat', 'hadith'})
        if unknown_classes:
            # No original stylesheet accompanies the extracted asset. Keep its
            # text and report unmapped classes instead of guessing that they
            # encode a particular semantic style or silently claiming fidelity.
            self.warnings.append({'kind': 'unmapped_css_class', 'tag': tag,
                                  'classes': unknown_classes, 'textPreserved': True,
                                  'requiresReview': True})
        if tag == 'img':
            # This edition references a seal illustration absent from the APK
            # asset directory. Report rather than silently pretending it exists.
            self.warnings.append({'kind': 'source_image', 'src': attrs.get('src', ''),
                                  'alt': attrs.get('alt', ''), 'requiresReview': True})
            return
        if tag in {'ol', 'ul'}:
            self.flush()
            try:
                start = int(attrs.get('start', '1'))
            except (TypeError, ValueError):
                start = 1
                self.warnings.append({'kind': 'invalid_list_start', 'value': attrs.get('start')})
            self.lists.append({'kind': 'ordered' if tag == 'ol' else 'unordered',
                               'index': start - 1, 'marker': attrs.get('type')})
        if tag == 'li' and self.lists:
            self.flush()
            active = self.lists[-1]
            try:
                # HTML's explicit value restarts ordered-list numbering. The
                # source uses this in topic 120; renumbering it would silently
                # alter meaningful formatting even though text stays intact.
                active['index'] = int(attrs['value']) if active['kind'] == 'ordered' and 'value' in attrs else active['index'] + 1
            except (TypeError, ValueError):
                active['index'] += 1
                self.warnings.append({'kind': 'invalid_list_value', 'value': attrs['value']})
            self.lists[-1]['emitted'] = False
        if tag in {'p', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'li', 'blockquote', 'dir', 'div', 'td', 'tr', 'br', 'hr'}:
            self.flush()
        if tag not in {'br', 'hr'}:
            self.frames.append((tag, attrs))
        if tag in {'p', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'li', 'blockquote', 'dir', 'div', 'td', 'tr', 'br'}:
            self.metadata = self.classify(tag, attrs)

    def handle_startendtag(self, tag, attrs):
        self.handle_starttag(tag, attrs)
        if tag not in {'img', 'br', 'hr'}:
            self.handle_endtag(tag)

    def handle_endtag(self, tag):
        if tag in {'p', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'li', 'blockquote', 'dir', 'div', 'td', 'tr', 'ol', 'ul'}:
            self.flush()
        for i in range(len(self.frames)-1, -1, -1):
            if self.frames[i][0] == tag:
                del self.frames[i:]
                break
        if tag in {'ol', 'ul'} and self.lists:
            self.lists.pop()
        self.metadata = self.classify()

    def handle_data(self, data):
        self.add(data)

    def finish(self, source):
        self.feed(canonical_html(source))
        self.close()
        self.flush()
        text = normalized(' '.join(b['text'] for b in self.blocks))
        expected = visible_text(source)
        # Independent text extraction preserves all words and source punctuation.
        # Formatting boundaries can introduce whitespace only.
        if tokens(text) != tokens(expected):
            raise ValueError(f'Conversion lost or modified text for {self.topic_id}')
        if ''.join(text.split()) != regex_visible_characters(source):
            raise ValueError(f'Independent character-preservation check failed for {self.topic_id}')
        return self.blocks


def convert(source, topic_id):
    converter = SemanticConverter(topic_id)
    blocks = converter.finish(source)
    return blocks, converter


def load_source(root):
    db_path = root / 'Final_Book/Original/Sealed_Nectar.sqlite'
    with sqlite3.connect(f'{db_path.resolve().as_uri()}?mode=ro', uri=True) as conn:
        conn.row_factory = sqlite3.Row
        integrity = conn.execute('PRAGMA integrity_check').fetchone()[0]
        data = {name: [dict(r) for r in conn.execute(f'SELECT * FROM {name} ORDER BY id')]
                for name in ('chapter', 'topic', 'topic_heading')}
    return db_path, integrity, data


def load_legacy(repo):
    chapters = {}
    legacy_dir = repo/'tool/seerah/legacy'
    if not legacy_dir.exists():
        legacy_dir = repo/'assets'
    for path in legacy_dir.glob('ar_raheeq_ch*.json'):
        data = json.loads(path.read_text())
        for chapter in data.get('book', {}).get('chapters', [data]):
            if 'number' in chapter:
                chapters[chapter['number']] = chapter
    return chapters


def compare_legacy(source, legacy, blocks=None):
    source_tokens = tokens(visible_text(source))
    old_tokens = tokens(' '.join(p['text'] for p in legacy.get('paragraphs', [])))
    matcher = difflib.SequenceMatcher(a=source_tokens, b=old_tokens, autojunk=False)
    matched = sum(m.size for m in matcher.get_matching_blocks())
    covered = set()
    for match in matcher.get_matching_blocks():
        covered.update(range(match.a, match.a + match.size))
    paragraph_coverage = []
    start = 0
    for block in blocks or []:
        size = len(tokens(block['text']))
        matched_words = sum(index in covered for index in range(start, start+size))
        paragraph_coverage.append({'id': block['id'], 'sourceWords': size,
                                   'matchedWords': matched_words,
                                   'unmatchedWords': size-matched_words})
        start += size
    source_references = re.findall(r'\[[^\]\n]{1,150}\]', visible_text(source))
    legacy_text = ' '.join(p['text'] for p in legacy.get('paragraphs', []))
    legacy_references = re.findall(r'\[[^\]\n]{1,150}\]', legacy_text)
    reference_normalize = lambda value: normalized(value).casefold()
    old_reference_set = {reference_normalize(r) for r in legacy_references}
    diff_counts = collections.Counter()
    for op, i1, i2, j1, j2 in matcher.get_opcodes():
        if op != 'equal':
            diff_counts[op+'SourceTokens'] += i2-i1
            diff_counts[op+'LegacyTokens'] += j2-j1
    return {'exactNormalizedTextMatch': source_tokens == old_tokens,
            'sourceVisibleWords': len(source_tokens), 'legacyWords': len(old_tokens),
            'matchingTokens': matched,
            'sourceTokenCoverage': round(matched/max(1, len(source_tokens)), 6),
            'differenceCounts': dict(diff_counts),
            'legacyParagraphs': len(legacy.get('paragraphs', [])),
            'sourceParagraphCoverage': paragraph_coverage,
            'sourceBracketedAnnotations': len(source_references), 'legacyBracketedAnnotations': len(legacy_references),
            'annotationCountDefinition': 'All bracketed source annotations, including citations, editorial glosses and honorifics; not a bibliographic reference count.',
            'sourceBracketedAnnotationsAbsentOrModified': sum(reference_normalize(r) not in old_reference_set for r in source_references),
            'sourceSemanticTypes': dict(collections.Counter(b['type'] for b in blocks or [])),
            'sourceInlineFormattedBlocks': sum(bool(b.get('spans')) for b in blocks or []),
            'legacySemanticFormatting': 'Plain text only; inline bold/italic, native lists and quotation structure not represented.',
            'duplicateLegacyParagraphIds': [p['id'] for i,p in enumerate(legacy.get('paragraphs', []))
                                            if p['text'] in [earlier['text'] for earlier in legacy.get('paragraphs', [])[:i]]]}



def assert_rights(record_path, source_hash):
    if record_path is None:
        raise ValueError('Production publication requires --rights-file with verified redistribution evidence.')
    record = json.loads(record_path.read_text())
    for name in ('edition', 'rightsHolder', 'redistributionScope', 'evidence', 'verifiedBy', 'verifiedOn'):
        if not isinstance(record.get(name), str) or not record[name].strip():
            raise ValueError(f'Rights record requires non-empty {name}.')
    if record.get('redistributionPermitted') is not True or record.get('sourceSha256') != source_hash:
        raise ValueError('Rights record must permit redistribution and match the exact source SHA-256.')
    if record.get('sourceIssuesReviewed') is not True or not str(record.get('sourceReviewNotes', '')).strip():
        raise ValueError('Publishing requires sourceIssuesReviewed and sourceReviewNotes addressing the documented source defects.')
    return record


def extraction_audit(root, data):
    final = root/'Final_Book'
    complete = json.loads((final/'Complete_Book.json').read_text())
    toc = json.loads((final/'Table_of_Contents.json').read_text())
    expected = []
    topic_by_ch = collections.defaultdict(list)
    heading_by_ch = collections.defaultdict(list)
    for topic in data['topic']:
        topic_by_ch[topic['chapter_id']].append(topic)
    for heading in data['topic_heading']:
        heading_by_ch[heading['chapter_id']].append(heading)
    for chapter in data['chapter']:
        expected.append({**chapter, 'headings': heading_by_ch[chapter['id']], 'topics': topic_by_ch[chapter['id']]})
    chapter_files = list((final/'Chapters').glob('*/chapter.json'))
    actual_chapters = sorted((json.loads(p.read_text()) for p in chapter_files), key=lambda c: c['id'])
    toc_chapters = toc.get('chapters', []) if isinstance(toc, dict) else toc
    report = json.loads((final/'Extraction_Report.json').read_text())
    html_topics = re.findall(r'<h2 id="topic-(\d+)">.*?</h2>\s*(.*?)(?=<h2 id="topic-\d+">|</section>)',
                             (final/'Complete_Book.html').read_text(), re.S)
    html_lookup = {int(tid): visible_text(html.unescape(fragment)) for tid, fragment in html_topics}
    expected_toc = [{'id': c['id'], 'title': c['name'],
                     'topics': [{'id': t['id'], 'title': t['name']} for t in c['topics']],
                     'headings': c['headings']} for c in expected]
    return {'completeBookJsonEqualsDatabase': complete.get('chapters') == expected,
            'chapterJsonFiles': len(chapter_files),
            'allChapterJsonEqualsDatabase': actual_chapters == expected,
            'tableOfContentsChapters': len(toc_chapters),
            'completeHtmlBytes': (final/'Complete_Book.html').stat().st_size,
            'completeHtmlExists': (final/'Complete_Book.html').is_file(),
            'completeHtmlTopics': len(html_topics),
            'completeHtmlTopicTextEqualsDatabase': all(
                html_lookup.get(t['id']) == visible_text(t['content']) for t in data['topic']),
            'extractionReport': report,
            'tableOfContentsMetadataMatches': toc_chapters == expected_toc}


def prepare(root, repo, output, report_path, rights_path=None):
    started = time.perf_counter()
    db_path, integrity, data = load_source(root)
    source_hash = sha256(db_path.read_bytes())
    # Both the default staging tree and other locations under build/ are safe.
    try:
        output.resolve().relative_to((repo/'build').resolve())
        staging = True
    except ValueError:
        staging = False
    rights = assert_rights(rights_path, source_hash) if not staging else None
    raw = root/'raw/base/assets/arm'
    legacy = load_legacy(repo)
    topics_by_ch = collections.defaultdict(list)
    headings_by_ch = collections.defaultdict(list)
    for t in data['topic']:
        topics_by_ch[t['chapter_id']].append(t)
    for h in data['topic_heading']:
        headings_by_ch[h['chapter_id']].append(h)
    book = {'id': 'ar-raheeq-al-makhtum', 'title': 'Ar-Raheeq Al-Makhtum',
            'subtitle': 'The Sealed Nectar', 'author': 'Safiur-Rahman Al-Mubarakpuri',
            'language': 'en', 'contentVersion': f'sqlite-{source_hash[:16]}-v{SCHEMA_VERSION}',
            'sourceSha256': source_hash, 'distribution': 'verified' if rights else 'staging-only-unverified-rights',
            'chapters': []}
    audit_topics = []
    chapter_audit = []
    all_topic_assets = []
    inverted = collections.defaultdict(list)
    paragraph_hashes = collections.defaultdict(list)
    topic_hashes = collections.defaultdict(list)
    unsupported = []
    tags = collections.Counter()
    raw_words = raw_chars = visible_words = visible_chars = block_count = empty_removed = 0
    legacy_map = {'version': 1, 'contentVersion': book['contentVersion'], 'topics': {}}
    for chapter in data['chapter']:
        cid = chapter['id']
        old_ch = legacy.get(cid, {})
        source_topics = topics_by_ch[cid]
        meta_ch = {'id': f'ch-{cid}', 'number': cid, 'title': chapter['name'],
                   'arabicTitle': old_ch.get('arabicTitle', ''), 'totalTopics': len(source_topics),
                   'declaredTopics': chapter['topics_count'], 'topics': []}
        chapter_audit.append({'chapterId': cid, 'declaredTopics': chapter['topics_count'],
                              'actualTopics': len(source_topics), 'headings': len(headings_by_ch[cid]),
                              'legacyTopics': len(old_ch.get('topics', []))})
        old_topics = {t['id']: t for t in old_ch.get('topics', [])}
        for local_index, source_topic in enumerate(source_topics, 1):
            tid = f'ch-{cid}-t-{local_index}'
            blocks, converter = convert(source_topic['content'] or '', tid)
            text = ' '.join(b['text'] for b in blocks)
            if text and text[-1].isalnum():
                # A missing final stop can be innocuous, but topic 174 ends in
                # a cut-off word in the supplied database. Flag candidates for
                # edition comparison; never manufacture a missing ending.
                converter.warnings.append({'kind': 'possible_truncated_ending',
                                           'paragraphId': blocks[-1]['id'],
                                           'requiresReview': True})
            count = len(tokens(text))
            content_hash = sha256(compact(blocks))
            topic_hashes[sha256(normalized(text))].append(source_topic['id'])
            raw_words += len(source_topic['content'].split())
            raw_chars += len(source_topic['content'])
            visible_words += count
            visible_chars += len(normalized(text))
            block_count += len(blocks)
            empty_removed += converter.presentation_empty_blocks
            tags.update(converter.tags)
            for b in blocks:
                paragraph_hashes[sha256(b['text'])].append(b['id'])
            asset = f'chapters/{cid:03d}/{local_index:03d}.json'
            topic = {'id': tid, 'title': source_topic['name'], 'number': source_topic['id'],
                     'sourceTopicId': source_topic['id'], 'contentHash': content_hash,
                     'paragraphs': blocks}
            if converter.warnings:
                topic['sourceWarnings'] = converter.warnings
                unsupported.extend({'sourceTopicId': source_topic['id'], **w} for w in converter.warnings)
            meta_topic = {k: topic[k] for k in ('id', 'title', 'number', 'sourceTopicId', 'contentHash')}
            meta_topic.update({'contentAsset': ASSET_PREFIX+asset,
                               'studyAsset': f'{ASSET_PREFIX}study_aids/{source_topic["id"]:03d}.json',
                               'wordCount': count, 'readingMinutes': max(1, math.ceil(count/200)),
                               'available': True, 'studyAvailable': False})
            if converter.warnings:
                meta_topic['requiresSourceReview'] = True
            meta_ch['topics'].append(meta_topic)
            all_topic_assets.append((asset, topic))
            global_index = len(all_topic_assets)-1
            for term in search_terms(source_topic['name']+' '+text):
                inverted[term].append(global_index)
            old = old_topics.get(tid)
            legacy_map['topics'][tid] = tid
            topic_audit = {'id': tid, 'sourceTopicId': source_topic['id'], 'chapterId': cid,
                           'localOrder': local_index, 'contentHash': content_hash,
                           'sourceBlocks': len(blocks), 'sourceWords': count,
                           'convertedTextMatchesIndependentExtractor': True,
                           'convertedCharactersMatchRegexExtractor': True,
                           'sourceWarnings': converter.warnings,
                           'legacyPresent': old is not None}
            if old:
                topic_audit['legacyTitleExact'] = old['title'] == source_topic['name']
                topic_audit['legacyComparison'] = compare_legacy(source_topic['content'], old, blocks)
            audit_topics.append(topic_audit)
        meta_ch['readingMinutes'] = max(1, math.ceil(sum(t['wordCount'] for t in meta_ch['topics'])/200))
        book['chapters'].append(meta_ch)
    ids = {c['id'] for c in data['chapter']}
    unassigned_topics = [t['id'] for t in data['topic'] if t['chapter_id'] not in ids]
    unassigned_headings = [t['id'] for t in data['topic_heading'] if t['chapter_id'] not in ids]
    if integrity != 'ok' or unassigned_topics or unassigned_headings or len(data['chapter']) != 48 or any(not t['sourceBlocks'] for t in audit_topics):
        raise ValueError('Source integrity, ownership, chapter-count, or empty-topic validation failed.')
    index = {'version': 1, 'contentVersion': book['contentVersion'],
             'topics': [t['id'] for _, t in all_topic_assets],
             'terms': dict(sorted(inverted.items()))}
    output.mkdir(parents=True, exist_ok=True)
    encoded_sizes = []
    parse_us = []
    for asset, value in all_topic_assets:
        path = output/asset
        path.parent.mkdir(parents=True, exist_ok=True)
        raw_json = compact(value)
        path.write_text(raw_json)
        encoded_sizes.append(len(raw_json.encode()))
        clock = time.perf_counter_ns()
        json.loads(raw_json)
        parse_us.append((time.perf_counter_ns()-clock)/1000)
    for name, value in [('manifest.json', book), ('search_index.json', index), ('legacy_ids.json', legacy_map)]:
        (output/name).write_text(compact(value))
    # Metadata-only chapter serialization comparison, using identical topic data.
    chapter_packages = [compact({'id': c['id'], 'topics': [v for _, v in all_topic_assets if v['id'].startswith(c['id']+'-t-')]}).encode()
                        for c in book['chapters']]
    topic_bytes = b''.join(compact(t).encode() for _, t in all_topic_assets)
    same_topic_records = [t for t in audit_topics if t['legacyPresent']]
    exact = sum(t['legacyComparison']['exactNormalizedTextMatch'] for t in same_topic_records)
    duplicate_paragraphs = [locations for locations in paragraph_hashes.values() if len(locations)>1]
    suspicious = [{'id': t['id'], 'backslashAmpersandArtifactCount': t['content'].count('\\&&')}
                  for t in data['topic'] if '\\&&' in t['content']]
    source_topic_lookup = {t['id']: t for t in data['topic']}
    heading_metadata_differences = []
    for heading in data['topic_heading']:
        topic = source_topic_lookup.get(heading['id'])
        if topic is None or (heading['name'], heading['chapter_id']) != (topic['name'], topic['chapter_id']):
            heading_metadata_differences.append({
                'sourceHeadingId': heading['id'],
                'sourceTopicId': topic['id'] if topic else None,
                'headingName': heading['name'], 'topicName': topic['name'] if topic else None,
                'headingChapterId': heading['chapter_id'],
                'topicChapterId': topic['chapter_id'] if topic else None})
    report = {'schemaVersion': SCHEMA_VERSION,
              'source': {'databaseSha256': source_hash, 'rawArmSha256': sha256(raw.read_bytes()),
                         'rawArmEqualsDatabase': raw.read_bytes() == db_path.read_bytes(), 'integrityCheck': integrity,
                         'editionVerification': 'Unverified: extracted APK database has no verifiable edition or rights statement.',
                         'redistributionPermission': 'Verified by supplied rights record' if rights else 'NOT VERIFIED; full content is staging only.'},
              'counts': {'chapters': len(data['chapter']), 'sourceTopics': len(data['topic']),
                         'sourceHeadings': len(data['topic_heading']), 'semanticBlocks': block_count,
                         'semanticBlockTypes': dict(collections.Counter(b['type'] for _,topic in all_topic_assets for b in topic['paragraphs'])),
                         'rawContentCharacters': raw_chars, 'rawWhitespaceWordCount': raw_words,
                         'visibleWhitespaceWordCount': visible_words, 'visibleNormalizedCharacters': visible_chars,
                         'emptyPresentationBlocksRemoved': empty_removed,
                         'wordCountDefinition': 'Raw: SQLite content.split(); visible: whitespace-delimited rendered text after HTML/entity/escaped-quote conversion.'},
              'validation': {'allDeclaredTopicCountsMatch': all(c['declaredTopics']==c['actualTopics'] for c in chapter_audit),
                             'sourceTopicOrder': [t['id'] for t in data['topic']],
                             'sourceHeadingOrderEqualsTopicOrder': [(h['id'], h['name'], h['chapter_id']) for h in data['topic_heading']] == [(t['id'], t['name'], t['chapter_id']) for t in data['topic']],
                             'sourceHeadingIdentityAndChapterOrderMatchesTopics': [(h['id'], h['chapter_id']) for h in data['topic_heading']] == [(t['id'], t['chapter_id']) for t in data['topic']],
                             'sourceHeadingNamesMatchTopics': [h['name'] for h in data['topic_heading']] == [t['name'] for t in data['topic']],
                             'sourceHeadingMetadataDifferenceCount': len(heading_metadata_differences),
                             'allConvertedTextMatchesIndependentExtractor': all(t['convertedTextMatchesIndependentExtractor'] for t in audit_topics),
                             'allConvertedCharactersMatchRegexExtractor': all(t['convertedCharactersMatchRegexExtractor'] for t in audit_topics),
                             'emptyTopics': [t['id'] for t in audit_topics if not t['sourceBlocks']],
                             'unassignedTopics': unassigned_topics, 'unassignedHeadings': unassigned_headings,
                             'duplicateWholeTopics': [loc for loc in topic_hashes.values() if len(loc)>1],
                             'repeatedSourceBlocks': len(duplicate_paragraphs),
                             'repeatedSourceBlockLocations': duplicate_paragraphs,
                             'repeatedSourceBlockNote': 'Exact repeated authored paragraphs/short quotations are retained. No conversion-created duplicate whole topics.'},
              'extractionFiles': extraction_audit(root, data),
              'legacyAudit': {'chapters': len(legacy), 'topics': len(same_topic_records),
                              'missingChapters': [c['id'] for c in data['chapter'] if c['id'] not in legacy],
                              'missingSourceTopics': [t['sourceTopicId'] for t in audit_topics if not t['legacyPresent']],
                              'exactNormalizedTopics': exact, 'modifiedOrIncompleteTopics': len(same_topic_records)-exact,
                              'allLegacyIdsPreserved': all(t['id'] in legacy_map['topics'] for t in same_topic_records),
                              'comparisonMethod': 'Exact case-sensitive whitespace tokens after HTML/entity/escaped-quote conversion; SequenceMatcher edit counts. Changes include punctuation, omitted references, truncation, and rewritten sentences; none automatically reconstructed.'},
              'sourceIssues': {'unsupportedOrExternalContent': unsupported, 'backslashAmpersandArtifacts': suspicious,
                               'headingMetadataDifferences': heading_metadata_differences,
                               'headingMetadataNote': 'Reader topic titles use topic.name. Original topic_heading metadata differences are reported without silently overwriting either source value.',
                               'possibleTruncatedTopicEndings': [w for w in unsupported if w['kind'] == 'possible_truncated_ending'],
                               'truncationDetectionNote': 'An alphanumeric final character is a review candidate, not proof of missing text. Topic 174 ends mid-word in the supplied source; no passage has been reconstructed.',
                               'chapter21TitleAppearsTruncated': data['chapter'][20]['name'].endswith('Battle of the'),
                               'authorizedEditionComparison': 'Not performed: no authorized comparison edition supplied or permission verified.'},
              'htmlTags': dict(tags), 'chapters': chapter_audit, 'topics': audit_topics,
              'sizes': {'sourceDatabaseBytes': db_path.stat().st_size,
                        'manifestBytes': (output/'manifest.json').stat().st_size,
                        'topicAssetsBytes': sum(encoded_sizes), 'topicAssetsCount': len(encoded_sizes),
                        'medianTopicBytes': statistics.median(encoded_sizes), 'maxTopicBytes': max(encoded_sizes),
                        'searchIndexBytes': (output/'search_index.json').stat().st_size,
                        'searchTerms': len(inverted), 'topicPayloadDeflateBytes': len(zlib.compress(topic_bytes,9)),
                        'chapterPackagingBytes': sum(map(len,chapter_packages)),
                        'maxChapterPayloadBytes': max(map(len,chapter_packages)),
                        'packagingDecision': 'Topic files bound reader loads to the selected source topic; chapter files force decoding up to maxChapterPayloadBytes. No next-topic prefetch.'},
              'hostBenchmark': {'python': sys.version.split()[0],
                                'topicJsonParseMedianMicroseconds': round(statistics.median(parse_us),3),
                                'topicJsonParseMaxMicroseconds': round(max(parse_us),3),
                                'note': 'Single desktop Python parse pass; not Android/Flutter latency, I/O, startup, frame, CPU, or memory measurement.'},
              'stagedOnly': staging, 'processingSeconds': round(time.perf_counter()-started,3)}
    report_path.parent.mkdir(parents=True, exist_ok=True)
    report_path.write_text(json.dumps(report, ensure_ascii=False, indent=2)+'\n')
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--source', type=Path, default=Path.home()/'Desktop/Sealed_Nectar_Extraction')
    parser.add_argument('--repo', type=Path, default=Path(__file__).resolve().parents[2])
    parser.add_argument('--output', type=Path)
    parser.add_argument('--report', type=Path)
    parser.add_argument('--rights-file', type=Path)
    args = parser.parse_args()
    output = args.output or args.repo/'build/seerah_prepared'
    report = prepare(args.source, args.repo, output,
                     args.report or args.repo/'docs/seerah/content-audit.json', args.rights_file)
    print(compact({'counts': report['counts'], 'legacyAudit': {k:v for k,v in report['legacyAudit'].items() if k not in {'missingSourceTopics'}},
                   'sizes': report['sizes'], 'stagedOnly': report['stagedOnly'], 'report': str(args.report or args.repo/'docs/seerah/content-audit.json')}))


if __name__ == '__main__':
    main()
