"""Converter tests use synthetic text, never licensed book passages."""
import importlib.util
import json
from pathlib import Path
import tempfile
import unittest

spec = importlib.util.spec_from_file_location('prepare_content', Path(__file__).with_name('prepare_content.py'))
content = importlib.util.module_from_spec(spec)
spec.loader.exec_module(content)


class ConverterTest(unittest.TestCase):
    def test_plain_text_and_escaped_quotes_preserve_punctuation(self):
        source = 'A \\"sample\\" sentence.. [Ref 1:2] Arabic ﷺ. A\\&&B'
        blocks, _ = content.convert(source, 'ch-1-t-1')
        self.assertEqual(blocks[0]['text'], 'A "sample" sentence.. [Ref 1:2] Arabic ﷺ. A\\&&B')
        self.assertEqual(blocks[0]['id'], 'ch-1-t-1-p-1')

    def test_semantic_styles_with_complete_text(self):
        source = '<h3>Heading</h3><p>Plain <strong>bold <em>both</em></strong> tail.</p><blockquote><p>Quoted.</p></blockquote>'
        blocks, _ = content.convert(source, 'topic')
        self.assertEqual([b['type'] for b in blocks], ['heading', 'paragraph', 'quote'])
        self.assertEqual(blocks[1]['text'], 'Plain bold both tail.')
        self.assertEqual(''.join(s['text'] for s in blocks[1]['spans']), blocks[1]['text'])
        self.assertTrue(blocks[1]['spans'][2]['bold'])
        self.assertTrue(blocks[1]['spans'][2]['italic'])

    def test_empty_wrappers_do_not_create_paragraphs(self):
        blocks, parser = content.convert('<p>&nbsp;</p><div><p>One.</p></div><p> </p><p>Two.<br><br>Three.</p>', 't')
        self.assertEqual([b['text'] for b in blocks], ['One.', 'Two.', 'Three.'])
        self.assertEqual(parser.presentation_empty_blocks, 2)

    def test_lists_preserve_numbering_and_hierarchy(self):
        source = '<ol start="3" type="a"><li><p>Third.</p><p>Still third.</p><ul><li>Child.</li></ul></li><li>Fourth.</li></ol>'
        blocks, _ = content.convert(source, 't')
        self.assertEqual([b['text'] for b in blocks], ['Third.', 'Still third.', 'Child.', 'Fourth.'])
        self.assertEqual(blocks[0]['list'], {'kind': 'ordered', 'depth': 0, 'index': 3, 'marker': 'a'})
        self.assertTrue(blocks[1]['list']['continuation'])
        self.assertEqual(blocks[2]['list']['depth'], 1)
        self.assertEqual(blocks[3]['list']['index'], 4)

    def test_headings_inside_lists_keep_heading_semantics(self):
        blocks, _ = content.convert('<ol><li><h3><a name="section"></a>Subheading <em>label</em></h3><p>Detail.</p></li></ol>', 't')
        self.assertEqual(blocks[0]['type'], 'heading')
        self.assertEqual(blocks[0]['level'], 3)
        self.assertEqual(blocks[0]['list']['index'], 1)
        self.assertEqual(blocks[1]['type'], 'listItem')
        self.assertTrue(blocks[1]['list']['continuation'])

    def test_list_explicit_values_restart_numbering(self):
        source = '<ol><li>First.</li><li value="1">Restart.</li><li>Second.</li><li value="5">Fifth.</li></ol>'
        blocks, _ = content.convert(source, 't')
        self.assertEqual([b['list']['index'] for b in blocks], [1, 1, 2, 5])

    def test_invalid_list_values_are_reported_without_losing_content(self):
        blocks, parser = content.convert('<ol start="bad"><li value="bad">Keep.</li><li>Next.</li></ol>', 't')
        self.assertEqual([b['text'] for b in blocks], ['Keep.', 'Next.'])
        self.assertEqual([b['list']['index'] for b in blocks], [1, 2])
        self.assertEqual([w['kind'] for w in parser.warnings], ['invalid_list_start', 'invalid_list_value'])

    def test_quote_at_start_of_list_item_emits_marker_once(self):
        blocks, _ = content.convert('<ul><li><blockquote>A quote.</blockquote><p>Detail.</p></li></ul>', 't')
        self.assertEqual(blocks[0]['type'], 'quote')
        self.assertNotIn('continuation', blocks[0]['list'])
        self.assertTrue(blocks[1]['list']['continuation'])

    def test_only_explicit_ayat_class_identifies_quran(self):
        blocks, _ = content.convert('<p class="ayat">Explicit quotation.</p><p class="hadith">Other quotation.</p><p>Allah is mentioned.</p>', 't')
        self.assertEqual([b['type'] for b in blocks], ['quran', 'quote', 'paragraph'])

    def test_semantic_class_tokens_survive_extra_presentation_classes(self):
        blocks, parser = content.convert('<p class="ayat legacy">Quotation.</p><span class="legacy">Keep.</span>', 't')
        self.assertEqual(blocks[0]['type'], 'quran')
        self.assertEqual(blocks[1]['text'], 'Keep.')
        self.assertEqual([w['kind'] for w in parser.warnings], ['unmapped_css_class', 'unmapped_css_class'])
        self.assertTrue(all(w['textPreserved'] for w in parser.warnings))

    def test_unsupported_markup_reports_and_preserves_text(self):
        blocks, parser = content.convert('<unusual>Keep every word.</unusual><p><img src="missing.png" alt="diagram"></p>', 't')
        self.assertEqual(blocks[0]['text'], 'Keep every word.')
        self.assertEqual([w['kind'] for w in parser.warnings], ['unsupported_tag', 'source_image'])
        self.assertEqual(parser.warnings[1]['alt'], 'diagram')

    def test_reference_links_and_superscripts_survive(self):
        blocks, _ = content.convert('<p>Ref <a href="#note"><sup>1</sup></a>.</p>', 't')
        reference = blocks[0]['spans'][1]
        self.assertEqual(reference['link'], '#note')
        self.assertTrue(reference['superscript'])

    def test_search_terms_match_reader_apostrophe_hyphen_and_accent_rules(self):
        self.assertEqual(content.search_terms("Qur’an Al-Islām ALLAH's"), {'quran','al','islam','allahs'})

    def test_publishing_requires_matching_verified_rights(self):
        with self.assertRaisesRegex(ValueError, 'requires --rights-file'):
            content.assert_rights(None, 'abc')
        with tempfile.TemporaryDirectory() as temp:
            file = Path(temp)/'rights.json'
            record = {name: 'fixture' for name in ('edition','rightsHolder','redistributionScope','evidence','verifiedBy','verifiedOn')}
            record.update(redistributionPermitted=True, sourceSha256='other', sourceIssuesReviewed=True, sourceReviewNotes='Synthetic fixture only')
            file.write_text(json.dumps(record))
            with self.assertRaisesRegex(ValueError, 'exact source'):
                content.assert_rights(file, 'abc')
            record['sourceSha256'] = 'abc'
            file.write_text(json.dumps(record))
            self.assertEqual(content.assert_rights(file, 'abc'), record)
            record['sourceIssuesReviewed'] = False
            file.write_text(json.dumps(record))
            with self.assertRaisesRegex(ValueError, 'sourceIssuesReviewed'):
                content.assert_rights(file, 'abc')

    def test_legacy_audit_identifies_truncation_and_wording_change(self):
        audit = content.compare_legacy('<p>First sentence.</p><p>Complete final sentence.</p>', {'paragraphs':[{'text':'First sentence.'}]})
        self.assertFalse(audit['exactNormalizedTextMatch'])
        self.assertEqual(audit['matchingTokens'], 2)
        self.assertEqual(audit['differenceCounts']['deleteSourceTokens'], 3)


class SourceIntegrationTest(unittest.TestCase):
    @unittest.skipUnless((Path.home()/'Desktop/Sealed_Nectar_Extraction/Final_Book/Original/Sealed_Nectar.sqlite').exists(), 'private extraction not installed')
    def test_supplied_heading_identity_matches_but_one_name_is_truncated(self):
        _, _, data = content.load_source(Path.home()/'Desktop/Sealed_Nectar_Extraction')
        self.assertEqual([(h['id'], h['chapter_id']) for h in data['topic_heading']],
                         [(t['id'], t['chapter_id']) for t in data['topic']])
        topics = {t['id']: t for t in data['topic']}
        differences = [h for h in data['topic_heading'] if h['name'] != topics[h['id']]['name']]
        self.assertEqual([h['id'] for h in differences], [25])
        self.assertTrue(topics[25]['name'].startswith(differences[0]['name']))

    @unittest.skipUnless((Path.home()/'Desktop/Sealed_Nectar_Extraction/Final_Book/Original/Sealed_Nectar.sqlite').exists(), 'private extraction not installed')
    def test_entire_supplied_database_preserves_text_and_boundaries(self):
        _, integrity, data = content.load_source(Path.home()/'Desktop/Sealed_Nectar_Extraction')
        self.assertEqual(integrity, 'ok')
        self.assertEqual(len(data['chapter']), 48)
        self.assertEqual(len(data['topic']), 193)
        self.assertEqual(len(data['topic_heading']), 193)
        for topic in data['topic']:
            blocks, _ = content.convert(topic['content'], f't-{topic["id"]}')
            self.assertTrue(blocks)
            self.assertEqual(content.normalized(' '.join(b['text'] for b in blocks)), content.visible_text(topic['content']))
            self.assertEqual(len({b['id'] for b in blocks}), len(blocks))


if __name__ == '__main__':
    unittest.main()
