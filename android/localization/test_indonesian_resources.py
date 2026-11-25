"""Validate native Indonesian strings without requiring Gradle or a device.

Run from any directory with:
    python3 -m unittest discover -s android/localization -p 'test_*.py'
"""

from pathlib import Path
import json
import re
import unittest
import xml.etree.ElementTree as ET


RES = Path(__file__).resolve().parents[1] / "app/src/main/res"
ROOT = Path(__file__).resolve().parents[2]
FORMAT = re.compile(r"%(?:\d+\$)?[a-zA-Z]")


class IndonesianAndroidResourcesTest(unittest.TestCase):
    def setUp(self):
        self.source = ET.parse(RES / "values/strings.xml").getroot()
        self.translated = ET.parse(RES / "values-in/strings.xml").getroot()

    def test_every_native_message_has_an_indonesian_resource(self):
        source = {(e.tag, e.attrib["name"]) for e in self.source}
        translated = {(e.tag, e.attrib["name"]) for e in self.translated}
        self.assertEqual(source, translated)
        for entry in self.translated:
            with self.subTest(resource=entry.attrib["name"]):
                if entry.tag == "string":
                    self.assertTrue((entry.text or "").strip())
                else:
                    self.assertTrue(list(entry))
                    self.assertTrue(all((item.text or "").strip() for item in entry))

    def test_printf_parameters_are_preserved(self):
        translated = {e.attrib["name"]: e for e in self.translated}
        for entry in self.source:
            with self.subTest(resource=entry.attrib["name"]):
                target = translated[entry.attrib["name"]]
                if entry.tag == "plurals":
                    # Indonesian has only CLDR `other`, unlike Arabic/English.
                    original = entry.find("item[@quantity='other']")
                    localized = target.find("item[@quantity='other']")
                    self.assertIsNotNone(original)
                    self.assertIsNotNone(localized)
                    self.assertEqual(
                        FORMAT.findall(original.text or ""),
                        FORMAT.findall(localized.text or ""),
                    )
                    self.assertEqual([e.attrib["quantity"] for e in target], ["other"])
                elif entry.attrib.get("formatted") != "false":
                    self.assertEqual(
                        FORMAT.findall(entry.text or ""),
                        FORMAT.findall(target.text or ""),
                    )

    def test_per_app_language_uses_canonical_id(self):
        config = ET.parse(RES / "xml/locales_config.xml").getroot()
        android_name = "{http://schemas.android.com/apk/res/android}name"
        languages = [entry.attrib[android_name] for entry in config]
        self.assertEqual(languages, ["en", "ar", "id"])

    def test_flutter_channel_metadata_matches_each_source_arb(self):
        messages = {
            "prayer_reminder_channel_name": "notifChannelPrayerReminderName",
            "prayer_reminder_channel_description": "notifChannelPrayerReminderDesc",
            "prayer_adhan_channel_name": "notifChannelPrayerAdhanName",
            "prayer_adhan_channel_description": "notifChannelPrayerAdhanDesc",
            "prayer_preview_channel_name": "notifChannelPrayerPreviewName",
            "prayer_preview_channel_description": "notifChannelPrayerPreviewDesc",
        }
        for language, qualifier in [("en", "values"), ("ar", "values-ar"), ("id", "values-in")]:
            resources = {
                entry.attrib["name"]: entry.text
                for entry in ET.parse(RES / qualifier / "strings.xml").getroot()
                if entry.tag == "string"
            }
            arb = json.loads((ROOT / f"lib/l10n/app_{language}.arb").read_text())
            for native_name, arb_name in messages.items():
                with self.subTest(language=language, resource=native_name):
                    self.assertEqual(resources[native_name], arb[arb_name])

    def test_all_flutter_prayer_channels_have_native_refresh_metadata(self):
        dart = (ROOT / "lib/features/prayer_alarm/services/prayer_alarm_service.dart").read_text()
        native = (ROOT / "android/app/src/main/kotlin/com/sukoon/launcher/NativeAppLocale.kt").read_text()
        flutter_channels = set(re.findall(r"AndroidNotificationChannel\(\s*'([^']+)'", dart))
        native_channels = set(re.findall(r'Triple\("([^"]+)"', native))
        self.assertTrue(flutter_channels)
        self.assertLessEqual(flutter_channels, native_channels)

    def test_no_untranslated_english_except_original_product_name(self):
        originals = {e.attrib["name"]: e for e in self.source if e.tag == "string"}
        for entry in self.translated:
            # `Timer` is the selected Indonesian glossary term as well as an
            # English technical cognate, so this compact title is intentional.
            if entry.tag != "string" or entry.attrib["name"] in {"app_name", "focus_timer_title"}:
                continue
            with self.subTest(resource=entry.attrib["name"]):
                self.assertNotEqual(entry.text, originals[entry.attrib["name"]].text)


if __name__ == "__main__":
    unittest.main()
