"""Asset contracts for local complete content, legacy catalogs and source staging.

Runs on Python's standard library. Private source/study staging is optional; it
never grants redistribution rights or approval of AI-generated religious content.
"""
import hashlib
import json
from pathlib import Path
import re
import unittest

from prepare_content import compact, load_source, search_terms, visible_text, normalized

ROOT = Path(__file__).resolve().parents[2]
STAGED = ROOT / 'build/seerah_prepared'
SOURCE = Path.home() / 'Desktop/Sealed_Nectar_Extraction'


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def topics(manifest):
    return [topic for chapter in manifest['chapters'] for topic in chapter['topics']]


def resolve(base, asset):
    prefix = 'assets/seerah/'
    if not asset.startswith(prefix):
        raise AssertionError(f'Unexpected Seerah asset path: {asset}')
    path = (base / asset[len(prefix):]).resolve()
    if not path.is_relative_to(base.resolve()):
        raise AssertionError('Asset escapes the Seerah directory')
    return path


def manifests():
    for name, prefix in [('manifest.json', 'ar_raheeq'), ('manifest_hi.json', 'ar_raheeq_hi')]:
        yield read(ROOT / 'assets/seerah' / name), prefix


class ProductionAssetContractTest(unittest.TestCase):
    def test_every_legacy_paragraph_and_progress_identifier_is_preserved(self):
        legacy = ROOT / 'tool/seerah/legacy'
        base = ROOT / 'assets/seerah'
        for manifest, prefix in manifests():
            self.assertEqual(len(manifest['chapters']), 48)
            if prefix == 'ar_raheeq' and manifest['distribution'] in {'verified', 'private-local-unverified-rights'}:
                # The existing app can carry the complete book for a private
                # local update without asserting public redistribution rights.
                self.assert_complete_catalog(manifest, base)
                continue
            self.assertEqual(manifest['distribution'], 'existing-legacy-content-only-rights-unverified')
            all_ids = []
            for chapter in manifest['chapters']:
                number = chapter['number']
                self.assertEqual(chapter['id'], f'ch-{number}')
                source_path = legacy / f'{prefix}_ch{number if number != 1 else "1_v2"}.json'
                original = read(source_path) if source_path.exists() else None
                if number == 1:
                    original = original['book']['chapters'][0]
                expected = original['topics'] if original else []
                self.assertEqual([t['id'] for t in chapter['topics']], [t['id'] for t in expected])
                for metadata, old in zip(chapter['topics'], expected):
                    all_ids.append(metadata['id'])
                    payload = read(resolve(base, metadata['contentAsset']))
                    self.assertEqual(payload.get('id', payload.get('topicId')), old['id'])
                    # Compare exact strings and IDs, not a lossy normalized version.
                    self.assertEqual(payload['paragraphs'], old['paragraphs'])
                    digest = hashlib.sha256(compact(payload['paragraphs']).encode()).hexdigest()
                    self.assertEqual(payload['contentHash'], digest)
                    self.assertEqual(metadata['contentHash'], digest)
                    aid = read(resolve(base, metadata['studyAsset']))
                    self.assertEqual(aid['topicId'], old['id'])
                    self.assertEqual(aid['sourceHash'], digest)
                    self.assertEqual(aid['topicSummary'], old.get('topicSummary', ''))
                    self.assertEqual(aid['keyPoints'], old.get('keyPoints', []))
                    self.assertEqual(aid['quiz'], old.get('quiz', []))
            self.assertEqual(len(all_ids), len(set(all_ids)))

    def assert_complete_catalog(self, manifest, base):
        from generate_study_aids import prepared_topics, validate_asset
        metadata = topics(manifest)
        self.assertEqual(len(metadata), 193)
        self.assertEqual([c['number'] for c in manifest['chapters']], list(range(1, 49)))
        self.assertEqual([t['sourceTopicId'] for t in metadata], list(range(1, 194)))
        self.assertRegex(manifest['sourceSha256'], r'^[0-9a-f]{64}$')
        source_lookup = None
        if (SOURCE / 'Final_Book/Original/Sealed_Nectar.sqlite').exists():
            db, integrity, data = load_source(SOURCE)
            self.assertEqual(integrity, 'ok')
            self.assertEqual(hashlib.sha256(db.read_bytes()).hexdigest(), manifest['sourceSha256'])
            source_lookup = {t['id']: t for t in data['topic']}
        prepared = {t['id']: t for t in prepared_topics(base)}
        self.assertEqual(set(prepared), {t['id'] for t in metadata})
        for chapter in manifest['chapters']:
            self.assertEqual(chapter['id'], f'ch-{chapter["number"]}')
            self.assertEqual(chapter['totalTopics'], len(chapter['topics']))
            for local, entry in enumerate(chapter['topics'], 1):
                self.assertEqual(entry['id'], f'ch-{chapter["number"]}-t-{local}')
                self.assertTrue(entry['available'])
                self.assertTrue(entry['studyAvailable'])
                payload = prepared[entry['id']]
                digest = hashlib.sha256(compact(payload['paragraphs']).encode()).hexdigest()
                self.assertEqual(payload['contentHash'], digest)
                self.assertEqual(entry['contentHash'], digest)
                self.assertTrue(payload['paragraphs'])
                self.assertEqual(len({p['id'] for p in payload['paragraphs']}), len(payload['paragraphs']))
                text = normalized(' '.join(p['text'] for p in payload['paragraphs']))
                self.assertEqual(len(text.split()), entry['wordCount'])
                if source_lookup is not None:
                    original = source_lookup[entry['sourceTopicId']]
                    self.assertEqual(entry['title'], original['name'])
                    self.assertEqual(text, visible_text(original['content']))
                # Pending model-authored aids remain usable with explicit
                # provenance, review status and disclaimer. Strict human-review
                # validation is an opt-in publication check, not this contract.
                validate_asset(read(resolve(base, entry['studyAsset'])), payload)

    def test_manifests_are_metadata_only_and_search_references_are_bounded(self):
        base = ROOT / 'assets/seerah'
        for manifest, prefix in manifests():
            entries = topics(manifest)
            forbidden = {'paragraphs', 'blocks', 'topicSummary', 'summary', 'keyPoints', 'keyLearnings', 'quiz', 'questions'}
            self.assertTrue(all(not forbidden.intersection(t) for t in entries))
            index = read(base / ('hinglish/search_index.json' if prefix.endswith('_hi') else 'search_index.json'))
            self.assertEqual(index['topics'], [t['id'] for t in entries])
            corpus = []
            for t in entries:
                payload = read(resolve(base, t['contentAsset']))
                corpus.append(search_terms(t['title']+' '+' '.join(p['text'] for p in payload['paragraphs'])))
            for term, posting in index['terms'].items():
                self.assertEqual(posting, sorted(set(posting)))
                self.assertTrue(posting)
                self.assertTrue(all(type(i) is int and 0 <= i < len(entries) for i in posting))
                self.assertTrue(all(term in corpus[i] for i in posting))
            for i, terms in enumerate(corpus):
                self.assertTrue(all(i in index['terms'].get(term, []) for term in terms))

    def test_pubspec_bundles_only_compact_production_representations(self):
        pubspec = (ROOT / 'pubspec.yaml').read_text()
        assets_block = pubspec.split('  assets:', 1)[1].split('\n  fonts:', 1)[0]
        assets = re.findall(r'^\s+-\s+([^#\n]+)', assets_block, re.M)
        assets = [a.strip().strip('\"\'') for a in assets]
        self.assertNotIn('assets/', assets)
        forbidden = re.compile(r'(?:^|/)(?:tool|build|raw|Final_Book|Original|legacy)(?:/|$)|ar_raheeq|Complete_Book|Sealed_Nectar|\.(?:sqlite|db|html|md)$', re.I)
        self.assertTrue(all(not forbidden.search(a) for a in assets))
        base = ROOT / 'assets/seerah'
        expected = {base/'manifest.json', base/'manifest_hi.json', base/'search_index.json', base/'hinglish/search_index.json', base/'introduction.json'}
        for manifest, _ in manifests():
            for t in topics(manifest):
                for kind in ('contentAsset', 'studyAsset'):
                    file = resolve(base, t[kind])
                    expected.add(file)
                    self.assertTrue(any(t[kind] == a or (a.endswith('/') and t[kind].startswith(a) and '/' not in t[kind][len(a):]) for a in assets))
        self.assertEqual({p.resolve() for p in base.rglob('*.json')}, {p.resolve() for p in expected})
        self.assertFalse(any(p.suffix.lower() in {'.sqlite','.db','.html','.md'} for p in base.rglob('*') if p.is_file()))

    def test_seerah_initialization_has_no_launcher_state_subscription(self):
        # Static scope contract, supplemented by the instrumented Flutter test.
        subscriptions = re.compile(r'\b(?:watch|read|listen)\s*\(\s*(?:bookProvider|seerahRepositoryProvider|readingProgressProvider|readerSettingsProvider|readerLanguageProvider|readerAnnotationsProvider|seerahIntroductionProvider)\b')
        offenders = []
        for file in (ROOT/'lib').rglob('*.dart'):
            if 'features/islamic_library' in file.as_posix():
                continue
            source = file.read_text()
            # Other modules have their own identically named reader providers.
            # Inspect only files that can refer to the Seerah declarations.
            imports_seerah_book = bool(re.search(r"import\s+['\"][^'\"]*islamic_library/providers/book_provider\.dart", source))
            startup_scope = file == ROOT/'lib/main.dart' or file == ROOT/'lib/screens/launcher_shell.dart' or file.parent == ROOT/'lib/providers'
            imports_seerah = bool(re.search(r"import\s+['\"][^'\"]*islamic_library/", source))
            if (imports_seerah_book or (startup_scope and imports_seerah)) and subscriptions.search(source):
                offenders.append(str(file.relative_to(ROOT)))
        self.assertEqual(offenders, [])
        provider = (ROOT/'lib/features/islamic_library/providers/book_provider.dart').read_text()
        self.assertIn('Provider.autoDispose<SeerahRepository>', provider)
        self.assertIn('FutureProvider.autoDispose<BookModel>', provider)
        self.assertNotIn('AssetManifest.loadFromAssetBundle', provider)
        self.assertNotIn('compute(', provider)
        self.assertFalse(re.search(r'webview|flutter_html|HtmlWidget|parseHtml', provider, re.I))


@unittest.skipUnless((STAGED/'manifest.json').exists(), 'private complete-book staging not generated')
class StagedCompleteBookContractTest(unittest.TestCase):
    def test_all_source_topics_have_metadata_content_and_valid_hashes(self):
        manifest = read(STAGED/'manifest.json')
        self.assertEqual(len(manifest['chapters']), 48)
        entries = topics(manifest)
        self.assertEqual(len(entries), 193)
        self.assertEqual([t['sourceTopicId'] for t in entries], list(range(1,194)))
        self.assertEqual([c['number'] for c in manifest['chapters']], list(range(1,49)))
        source_lookup = None
        if (SOURCE/'Final_Book/Original/Sealed_Nectar.sqlite').exists():
            _, integrity, database = load_source(SOURCE)
            self.assertEqual(integrity, 'ok')
            source_lookup = {t['id']: t for t in database['topic']}
        for chapter in manifest['chapters']:
            self.assertEqual(chapter['totalTopics'], len(chapter['topics']))
            self.assertEqual(chapter['declaredTopics'], len(chapter['topics']))
            for local, metadata in enumerate(chapter['topics'], 1):
                self.assertEqual(metadata['id'], f'ch-{chapter["number"]}-t-{local}')
                payload = read(resolve(STAGED, metadata['contentAsset']))
                self.assertEqual(payload['id'], metadata['id'])
                self.assertTrue(payload['paragraphs'])
                digest = hashlib.sha256(compact(payload['paragraphs']).encode()).hexdigest()
                self.assertEqual(payload['contentHash'], digest)
                self.assertEqual(metadata['contentHash'], digest)
                self.assertEqual(len({b['id'] for b in payload['paragraphs']}), len(payload['paragraphs']))
                rendered = normalized(' '.join(p['text'] for p in payload['paragraphs']))
                self.assertEqual(len(rendered.split()), metadata['wordCount'])
                if source_lookup is not None:
                    self.assertEqual(rendered, visible_text(source_lookup[metadata['sourceTopicId']]['content']))

    def test_available_study_aids_and_index_use_source_topic_references(self):
        from generate_study_aids import prepared_topics, validate_asset
        index = read(STAGED/'search_index.json')
        metadata = topics(read(STAGED/'manifest.json'))
        self.assertEqual(index['topics'], [t['id'] for t in metadata])
        self.assertTrue(all(posting == sorted(set(posting)) and all(type(i) is int and 0 <= i < 193 for i in posting) for posting in index['terms'].values()))
        # Generation may be resumed incrementally: validate present aids rather
        # than implying a partial generation pass is a completed book.
        for t in prepared_topics(STAGED):
            path = STAGED/'study_aids'/f'{t["sourceTopicId"]:03d}.json'
            if path.exists():
                validate_asset(read(path), t)


if __name__ == '__main__':
    unittest.main()
