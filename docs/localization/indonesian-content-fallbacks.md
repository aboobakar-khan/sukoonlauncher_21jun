# Indonesian religious-content language notices

## Scope and safeguards

UI translation and religious source translation are separate choices. This pass
does not translate Quran verses, hadith, supplications, tafsir or book content.
It preserves the existing Arabic strings, English/Urdu/Hinglish source text,
references, attribution and datasets. It adds visible Indonesian notices beside
source content rather than presenting an unverified Indonesian religious text.

`ReligiousContentNotice` renders notices only for the Indonesian interface.
English/Arabic users receive the exact existing child widget with no added
notice or layout wrapper. When used as a standalone notice it renders nothing
for English/Arabic. The notice wraps at the available width and does not reduce
the content's font size or accessibility scale.

## Display inventory

| Display | Source handling |
| --- | --- |
| Quran reader, focus and classic modes | Notices identify the verse's source language, independently of UI selection. |
| Quran word-by-word mode | Existing English glosses are explicitly marked as English fallback content. Arabic word order and RTL flow remain intact. |
| Tafsir bottom sheet | Notice uses the actual selected edition's language metadata. |
| Quran verse in Deen mode and widget dashboard | Existing bundled English excerpts are marked as English fallbacks. |
| Saved verses | Legacy saved content has no source-language field, so a neutral original-source notice avoids inventing provenance. |
| Curated dua reader and daily dua card | Existing English translation is labeled as fallback content. |
| Dua/Adhkar detail and Hisnul Muslim | Existing English translation and optional reward/explanation panels each carry a fallback notice. |
| Minimalist dua/hadith expandable cards | Existing English translations carry a fallback notice when displayed. |
| Hadith feed, daily card, list rows and reader modal | Untagged API/cache text is labeled as original-source-language content, not falsely asserted to match the language picker. |
| Seerah reading pages | Notice follows the independent reader-language preference: English or the existing Hinglish reader preference; the actual source is retained. |
| Donation Quran excerpt and embedded full-verse reader | Existing Dr. Mustafa Khattab English excerpt/embed remains unchanged and is identified as English source content. |
| Islamic Hub Wisdom card and expanded detail | Bundled English quote, detail and attribution remain verbatim; a source-language notice is shown for the Indonesian interface in both states. |

Arabic-only previews, Mushaf content and Arabic supplication blocks receive no
blanket Indonesian-translation warning. Ordinary localized encouragement in the
home reminder widget is interface copy, not an imported dataset; it does not need
a source-language warning.

## Quran fallback correctness

The existing Quran service can fall back from a requested remote language to the
bundled English file. `Verse` now has optional `translationLanguage` metadata:

- The service tags API/cache responses with the actual response language metadata, not the requested tag.
- Bundled fallback verses are explicitly tagged `en`.
- Older/custom callers may omit the optional field; those render a neutral
  original-source notice instead of guessing the selected language.
- The optional JSON field is read when available; no stored religious text or
  cache format is rewritten.

Arabic/Urdu/Persian source translations and tafsir retain RTL reading direction;
English/Indonesian source content uses LTR regardless of the interface direction.
No prayer, location, timezone, calculation, purchase or currency preference is
changed by these metadata/display additions.

## Known source limitations

- The current hadith model selects `hadithEnglish`, then `hadithUrdu`; legacy
  cached hadith records have untagged `text`. A reading-language option alone
  cannot prove the actual source text language. Generic notices intentionally
  expose this limitation without claiming the content is verified Indonesian.
- Existing English religious datasets and source citations are retained as-is;
  this implementation does not independently authenticate every preexisting
  religious claim, reward statement, hadith grade or attribution.
- A qualified Indonesian-speaking Muslim reviewer must review sensitive
  terminology and the eventual choice/licensing of any Indonesian religious
  dataset. No native-speaker or scholarly signoff is claimed.

## Checks added

`test/religious_content_notice_test.dart` contains six widget checks plus one
source-direction test for Indonesian notices, actual edition labels, unknown
legacy sources, English/Arabic child preservation, small-screen/large-font
wrapping and source-language direction. The coordinated root test run records
the execution result; this agent did not run a concurrent Flutter invocation.

`test/wisdom_content_notice_test.dart` adds three actual IslamicHubScreen /
WisdomService checks for Indonesian/English/Arabic card and detail states. Direct
Dart analysis passed, but these new Flutter tests were not executed: further
elevated runtime checks were stopped by the automatic approval service's
`session_turn_limit_exceeded` limit. The unsigned QA APK was built before this
Wisdom notice fix and needs a rebuild before it can validate the final tree.
The notice reuses existing messages; it does not add another ARB source-fallback
exception or alter `assets/wisdom.json`.

Dart formatting parsed the changed files successfully; the local SDK then
reported a blocked telemetry timestamp write outside the workspace. The original
compressed Hisnul dataset formatting was restored exactly, and only surgical
notice/import edits remain there. Scoped `git diff --check` completed cleanly.
