"""Regression cases for the localization contract parser (standard library)."""
import unittest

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


if __name__ == '__main__':
    unittest.main()
