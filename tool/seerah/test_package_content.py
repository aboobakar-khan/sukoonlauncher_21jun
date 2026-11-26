"""Packaging guardrails; no real book text or production assets are modified."""
import json
import hashlib
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch

from package_content import asset_path, check_content, package, preview_project, register_chapters
from prepare_content import compact


class PackagingTest(unittest.TestCase):
    def fixture(self, root):
        prepared, aids, repo = (root / name for name in ('prepared', 'aids', 'repo'))
        prepared.mkdir()
        aids.mkdir()
        repo.mkdir()
        for name in ('android', 'assets', 'lib', 'integration_test', 'test_driver'):
            (repo / name).mkdir()
        (repo / 'android/gradle.properties').write_text('org.gradle.jvmargs=-Xmx1G\n')
        for name in ('pubspec.lock', 'l10n.yaml', 'analysis_options.yaml', '.metadata'):
            (repo / name).write_text('')
        (repo / 'pubspec.yaml').write_text('flutter:\n  assets:\n    - assets/seerah/chapters/001/\n')
        paragraphs = [{'id': 'p1', 'text': 'Fixture'}]
        digest = hashlib.sha256(compact(paragraphs).encode()).hexdigest()
        manifest = {'sourceSha256': '0' * 64, 'contentVersion': 'fixture', 'chapters': []}
        source_id = 0
        topic_ids = []
        for chapter in range(1, 49):
            row = {'id': f'ch-{chapter}', 'number': chapter, 'topics': []}
            for ordinal in range(1, (146 if chapter == 1 else 1) + 1):
                source_id += 1
                tid = f'ch-{chapter}-t-{ordinal}'
                asset = f'chapters/{chapter:03}/{ordinal:03}.json'
                path = prepared / asset
                path.parent.mkdir(exist_ok=True, parents=True)
                path.write_text(compact({'id': tid, 'contentHash': digest, 'paragraphs': paragraphs}))
                (aids / f'{source_id:03}.json').write_text('{}')
                row['topics'].append({'id': tid, 'sourceTopicId': source_id, 'contentHash': digest,
                                      'contentAsset': 'assets/seerah/' + asset,
                                      'studyAsset': f'assets/seerah/study_aids/{source_id:03}.json'})
                topic_ids.append(tid)
            manifest['chapters'].append(row)
        (prepared / 'manifest.json').write_text(compact(manifest))
        (prepared / 'search_index.json').write_text(compact({'version': 1, 'contentVersion': 'fixture',
                                                            'topics': topic_ids, 'terms': {'fixture': list(range(193))}}))
        return repo, prepared, aids

    def test_asset_registration_preserves_other_catalogs_without_duplicates(self):
        original = ('flutter:\n  assets:\n'
                    '    - assets/app_icon.png\n'
                    '    - assets/seerah/chapters/001/\n'
                    '    - assets/seerah/chapters/002/\n'
                    '    - assets/seerah/manifest.json\n'
                    '    - assets/seerah/hinglish/chapters/001/\n')
        manifest = {'chapters': [{'number': i} for i in range(1, 49)]}
        result = register_chapters(original, manifest)
        self.assertEqual(result.count('    - assets/seerah/chapters/'), 48)
        self.assertIn('    - assets/seerah/chapters/048/\n', result)
        self.assertTrue(result.endswith('    - assets/seerah/hinglish/chapters/001/\n'))
        self.assertEqual(register_chapters(result, manifest), result)

    def test_publish_requires_rights_before_attempting_asset_changes(self):
        with tempfile.TemporaryDirectory() as directory:
            prepared = Path(directory)
            (prepared / 'manifest.json').write_text(json.dumps({'sourceSha256': 'fixture'}))
            with self.assertRaisesRegex(ValueError, 'rights-file'):
                check_content(prepared, prepared, prepared, publish=True)
            self.assertEqual(list(prepared.iterdir()), [prepared / 'manifest.json'])

    def test_content_paths_cannot_escape_staging(self):
        with tempfile.TemporaryDirectory() as directory:
            prepared = Path(directory)
            with self.assertRaises(ValueError):
                asset_path(prepared, 'assets/seerah/../secret.json')
            with self.assertRaises(ValueError):
                asset_path(prepared, '/absolute/topic.json')

    def test_preview_cannot_overwrite_an_unrelated_directory(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            target = root / 'existing'
            target.mkdir()
            file = target / 'keep.txt'
            file.write_text('keep')
            with self.assertRaisesRegex(ValueError, 'Refusing'):
                preview_project(root / 'repo', target)
            self.assertEqual(file.read_text(), 'keep')

    def test_preview_cannot_replace_source_project_or_ancestor(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for target in (root, root.parent):
                with self.assertRaisesRegex(ValueError, 'separate'):
                    preview_project(root, target)

    @patch('package_content.coverage', return_value={'counts': {'valid': 193, 'missing': 0, 'invalid': 0,
                                                             'exactSourceEvidenceVerified': 579, 'questions': 579, 'approved': 0}})
    def test_preview_copies_only_validated_files_and_forces_qa_package(self, _):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            repo, prepared, aids = self.fixture(root)
            (prepared / 'chapters/source.sqlite').write_text('must not enter app')
            (aids / 'evidence.json').write_text('must not enter app')
            target = root / 'preview'
            package(repo, prepared, aids, aids, preview=target)
            self.assertFalse((target / 'assets/seerah/chapters/source.sqlite').exists())
            self.assertFalse((target / 'assets/seerah/study_aids/evidence.json').exists())
            self.assertEqual(len(list((target / 'assets/seerah/study_aids').glob('*.json'))), 193)
            self.assertIn('sukoonQa=true', (target / 'android/gradle.properties').read_text())

    @patch('package_content.coverage', return_value={'counts': {'valid': 193, 'missing': 0, 'invalid': 0,
                                                             'exactSourceEvidenceVerified': 579, 'questions': 579, 'approved': 0}})
    def test_missing_search_index_and_bad_identity_fail_before_any_copy(self, _):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            repo, prepared, aids = self.fixture(root)
            target = root / 'preview'
            (prepared / 'search_index.json').unlink()
            with self.assertRaisesRegex(ValueError, 'Missing content asset'):
                package(repo, prepared, aids, aids, preview=target)
            self.assertFalse(target.exists())
            manifest_path = prepared / 'manifest.json'
            manifest = json.loads(manifest_path.read_text())
            manifest['chapters'][1]['number'] = 1
            manifest_path.write_text(compact(manifest))
            with self.assertRaisesRegex(ValueError, 'Chapter identity'):
                package(repo, prepared, aids, aids, preview=target)
            self.assertFalse(target.exists())

    @patch('package_content.coverage', return_value={'counts': {'valid': 193, 'missing': 0, 'invalid': 0,
                                                             'exactSourceEvidenceVerified': 579, 'questions': 579, 'approved': 0}})
    def test_local_integrates_complete_book_without_changing_native_identity(self, _):
        with tempfile.TemporaryDirectory() as directory:
            repo, prepared, aids = self.fixture(Path(directory))
            properties = (repo / 'android/gradle.properties').read_bytes()
            hinglish = repo / 'assets/seerah/hinglish/keep.json'
            hinglish.parent.mkdir(parents=True)
            hinglish.write_text('retain existing catalog')
            result = package(repo, prepared, aids, aids, local=True)
            self.assertTrue(result['privateLocal'])
            self.assertFalse(result['privatePreview'])
            manifest = json.loads((repo / 'assets/seerah/manifest.json').read_text())
            self.assertEqual(manifest['distribution'], 'private-local-unverified-rights')
            self.assertEqual(len(manifest['chapters']), 48)
            self.assertEqual(sum(len(c['topics']) for c in manifest['chapters']), 193)
            self.assertEqual(len(list((repo / 'assets/seerah/study_aids').glob('*.json'))), 193)
            self.assertEqual((repo / 'pubspec.yaml').read_text().count('    - assets/seerah/chapters/'), 48)
            self.assertEqual((repo / 'android/gradle.properties').read_bytes(), properties)
            self.assertEqual(hinglish.read_text(), 'retain existing catalog')
            with self.assertRaisesRegex(ValueError, 'rights-file'):
                package(repo, prepared, aids, aids)
            self.assertEqual(json.loads((repo / 'assets/seerah/manifest.json').read_text()), manifest)

    def test_local_cannot_be_combined_with_preview_or_publication(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            with self.assertRaisesRegex(ValueError, 'cannot target a preview'):
                package(root, root, root, root, local=True, preview=root/'preview')
            with self.assertRaisesRegex(ValueError, 'separate modes'):
                check_content(root, root, root, local=True, publish=True)


if __name__ == '__main__':
    unittest.main()
