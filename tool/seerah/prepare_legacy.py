#!/usr/bin/env python3
"""Repackage existing app content without expanding its unverified rights scope.

This keeps the existing English and Hinglish catalogs usable while the full
SQLite edition awaits source/rights review. It does not assert legacy accuracy
or permission. Originals are development inputs, never production assets.
"""
import argparse
import hashlib
import json
import math
from pathlib import Path
import re
import unicodedata

ROOT = Path(__file__).resolve().parents[2]


def compact(value):
    return json.dumps(value, ensure_ascii=False, separators=(',', ':'))


def write(path, value):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(compact(value), encoding='utf-8')


def prepare(legacy, output):
    index = json.loads((legacy / 'ar_raheeq_index.json').read_text())
    report = {'distribution': 'existing-legacy-content-only-rights-unverified',
              'catalogs': {}}
    for language, prefix, subdir, manifest_name in [
        ('English', 'ar_raheeq', '', 'manifest.json'),
        ('Hinglish', 'ar_raheeq_hi', 'hinglish/', 'manifest_hi.json'),
    ]:
        envelope = json.loads((legacy / f'{prefix}_ch1_v2.json').read_text())['book']
        book = {k: envelope[k] for k in ('id', 'title', 'subtitle', 'author')}
        book.update(language=language, contentVersion='legacy-split-v1',
                    distribution=report['distribution'], chapters=[])
        topic_ids, terms = [], {}
        global_number = 0
        total_words = 0
        original_paragraphs = []
        packed_paragraphs = []
        for entry in index['chapters']:
            n = entry['number']
            path = legacy / f'{prefix}_ch{n if n != 1 else "1_v2"}.json'
            chapter = (envelope['chapters'][0] if n == 1 else
                       json.loads(path.read_text()) if path.exists() else None)
            row = {'id': f'ch-{n}', 'number': n,
                   'title': chapter['title'] if chapter else entry['title'],
                   'arabicTitle': chapter.get('arabicTitle', '') if chapter else '',
                   'totalTopics': chapter.get('totalTopics', 0) if chapter else (entry.get('topics') or 0),
                   'topics': [], 'readingMinutes': 0}
            for ordinal, topic in enumerate(chapter['topics'] if chapter else [], 1):
                global_number += 1
                paragraphs = topic['paragraphs']
                original_paragraphs.extend(p['text'] for p in paragraphs)
                content_hash = hashlib.sha256(compact(paragraphs).encode()).hexdigest()
                words = sum(len(p['text'].split()) for p in paragraphs)
                total_words += words
                base = f'assets/seerah/{subdir}'
                content_asset = f'{base}chapters/{n:03}/{ordinal:03}.json'
                study_asset = f'{base}study_aids/{global_number:03}.json'
                meta = {k: topic[k] for k in ('id', 'title')}
                meta.update(number=global_number, sourceTopicId=global_number,
                            contentHash=content_hash, contentAsset=content_asset,
                            studyAsset=study_asset, wordCount=words,
                            readingMinutes=max(1, math.ceil(words / 200)),
                            available=True, studyAvailable=True)
                row['topics'].append(meta)
                row['readingMinutes'] += meta['readingMinutes']
                prepared = {'topicId': topic['id'], 'contentHash': content_hash,
                            'paragraphs': paragraphs}
                packed_paragraphs.extend(p['text'] for p in prepared['paragraphs'])
                write(output / content_asset.removeprefix('assets/seerah/'), prepared)
                # Preserve existing authored/generated aids and their stable quiz IDs.
                # Their audit status remains explicit; no false source validation claim.
                aid = {k: topic.get(k, [] if k != 'topicSummary' else '')
                       for k in ('topicSummary', 'keyPoints', 'quiz')}
                aid.update(topicId=topic['id'], sourceHash=content_hash,
                           generated=True, reviewStatus='legacy-unreviewed')
                write(output / study_asset.removeprefix('assets/seerah/'), aid)
                position = len(topic_ids)
                topic_ids.append(topic['id'])
                text = ' '.join([topic['title']] + [p['text'] for p in paragraphs])
                normalized = unicodedata.normalize('NFKD', text).lower()
                normalized = ''.join(c for c in normalized if not unicodedata.combining(c))
                normalized = normalized.replace("'", '').replace('’', '')
                for term in set(re.findall(r"[^\W_]+", normalized)):
                    terms.setdefault(term, []).append(position)
            row['readingMinutes'] = max(1, row['readingMinutes'])
            book['chapters'].append(row)
        if original_paragraphs != packed_paragraphs:
            raise ValueError('Legacy text changed while packaging')
        write(output / manifest_name, book)
        write(output / subdir / 'search_index.json',
              {'version': 1, 'topics': topic_ids, 'terms': dict(sorted(terms.items()))})
        report['catalogs'][language] = {
            'availableChapters': sum(bool(c['topics']) for c in book['chapters']),
            'topics': len(topic_ids), 'paragraphs': len(original_paragraphs),
            'wordsWhitespace': total_words,
            'manifestBytes': (output / manifest_name).stat().st_size,
            'textPreservation': 'exact-original-string-equality',
        }
    report['totalProductionBytes'] = sum(f.stat().st_size for f in output.rglob('*.json'))
    return report


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--legacy-dir', type=Path, default=ROOT / 'tool/seerah/legacy')
    parser.add_argument('--output', type=Path, default=ROOT / 'assets/seerah')
    args = parser.parse_args()
    print(json.dumps(prepare(args.legacy_dir, args.output), indent=2))


if __name__ == '__main__':
    main()
