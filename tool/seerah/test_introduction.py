"""Build-time exact text checks for the separate, optional introduction asset.

Never author text or infer permissions here. A recorded grant must be checked
against its real evidence by the maintainer before publishing any passage.
"""
import hashlib
import json
from pathlib import Path
import unittest

ROOT = Path(__file__).resolve().parents[2]


class IntroductionAssetTest(unittest.TestCase):
    def test_intro_has_only_requested_sections_with_no_unlicensed_prose(self):
        asset = ROOT / 'assets/seerah/introduction.json'
        catalog = json.loads(asset.read_text(encoding='utf-8'))
        self.assertEqual(catalog['schemaVersion'], 1)
        self.assertEqual(catalog['id'], 'sealed-nectar-introduction')
        self.assertEqual([s['id'] for s in catalog['sections']], [
            'why-study-seerah', 'about-book', 'author-preface',
        ])
        for section in catalog['sections']:
            if section['status'] == 'awaiting-source-and-permission':
                self.assertEqual(section['paragraphs'], [])
                self.assertIsNone(section['source'])
                self.assertIsNone(section['permission'])
                continue
            self.assertEqual(section['status'], 'available')
            self.assertTrue(section['paragraphs'])
            self.assertTrue(all(isinstance(p, str) and p.strip()
                                for p in section['paragraphs']))
            source, permission = section['source'], section['permission']
            self.assertEqual(source['provenance'], 'verbatim-published')
            self.assertIs(source['aiGenerated'], False)
            self.assertIs(source['aiRewritten'], False)
            self.assertEqual(permission['status'], 'verified')
            self.assertIs(permission['offlineAppRedistributionPermitted'], True)
            for field in ['title', 'author', 'publisher', 'edition', 'locator', 'url']:
                self.assertTrue(source[field].strip())
            for field in ['rightsHolder', 'license', 'verifiedBy', 'verifiedOn', 'evidenceUrl']:
                self.assertTrue(permission[field].strip())
            self.assertTrue(source['url'].startswith('https://'))
            self.assertTrue(permission['evidenceUrl'].startswith('https://'))
            # UTF-8 exact text, preserving punctuation/case/whitespace. Paragraphs
            # are joined using precisely two LF characters for the source hash.
            digest = hashlib.sha256('\n\n'.join(section['paragraphs']).encode('utf-8')).hexdigest()
            self.assertEqual(source['textSha256'], digest)
            self.assertEqual(permission['sourceTextSha256'], digest)


if __name__ == '__main__':
    unittest.main()
