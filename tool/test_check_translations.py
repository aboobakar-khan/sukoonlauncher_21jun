"""Regression cases for the localization contract parser (standard library)."""
import unittest
import contextlib
import io
import json
from pathlib import Path
import tempfile
from unittest.mock import patch

import check_translations as contracts

from check_translations import IcuMessage, placeholders, unique_object


class TranslationContractsTest(unittest.TestCase):
    def test_nested_plural_and_select_keep_typed_arguments(self):
        message = IcuMessage('{count, plural, =0{None} one{{name}} other{{kind, select, saved{{count} saved} other{{count} new}}}}')
        self.assertEqual(message.arguments, {'count': 'plural', 'name': 'simple', 'kind': 'select'})
        self.assertIn(('kind', 'select', {'saved', 'other'}), message.branches)

    def test_literal_apostrophes_do_not_swallow_arguments(self):
        self.assertEqual(IcuMessage("You've saved {count} items").arguments, {'count': 'simple'})

    def test_bad_icu_rejected(self):
        for message in ['{count', '{count, plural, one{One}}', '{n, select, other{yes} other{no}}', '{n, plural, other{{n}']:
            with self.subTest(message=message), self.assertRaises(ValueError):
                IcuMessage(message)

    def test_duplicate_json_keys_cannot_hide_a_missing_translation(self):
        with self.assertRaises(ValueError):
            unique_object([('message', 'first'), ('message', 'last')])

    def test_java_placeholders_allow_reordering_and_literal_percent(self):
        self.assertEqual(placeholders('%2$d items in %1$s (100%%)'), {(2, 'd'), (1, 's')})
        self.assertEqual(placeholders('100%% offline'), set())


class IndonesianContractsTest(unittest.TestCase):
    def check(self, source, target, *, identical=None, fallbacks=None):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / 'tool').mkdir()
            (root / 'tool/indonesian_translation_exceptions.json').write_text(
                json.dumps({'identical_messages': identical or {},
                            'english_source_fallbacks': fallbacks or {}}))
            contracts.ERRORS.clear()
            with patch.object(contracts, 'ROOT', root), contextlib.redirect_stdout(io.StringIO()):
                contracts.check_indonesian(
                    source, target,
                    {k: IcuMessage(v) for k, v in source.items()},
                    {k: IcuMessage(v) for k, v in target.items()},
                )
            errors = list(contracts.ERRORS)
            contracts.ERRORS.clear()
            return errors

    def test_unexpected_english_fallback_fails(self):
        self.assertTrue(self.check({'save': 'Save'}, {'save': 'Save'}))

    def test_shared_indonesian_term_requires_specific_review(self):
        self.assertEqual(self.check({'total': 'Total'}, {'total': 'Total'},
            identical={'total': 'Established Indonesian loanword.'}), [])

    def test_changed_arabic_source_fails(self):
        errors = self.check({'quote': 'بِسْمِ الله'}, {'quote': 'بسم الله'})
        self.assertTrue(any('Arabic source' in error for error in errors))

    def test_explicit_zero_message_must_survive(self):
        errors = self.check(
            {'count': '{n, plural, =0{None} other{{n} items}}'},
            {'count': '{n, plural, other{{n} item}}'})
        self.assertTrue(any('explicit plural' in error for error in errors))

    def test_source_fallback_label_must_be_documented(self):
        source = {'quote': 'Existing source quote'}
        target = {'quote': 'Terjemahan sumber (Inggris): Existing source quote'}
        self.assertTrue(self.check(source, target))
        self.assertEqual(self.check(source, target,
            fallbacks={'quote': 'Preserved source pending qualified review.'}), [])


if __name__ == '__main__':
    unittest.main()
