# English and Arabic localization coverage

Status recorded on 2026-11-25. This report reflects source and automated checks completed during the current continuation. It does not certify a native Arabic editorial review or complete Android device QA.

## Implemented coverage

- Flutter uses the official `gen-l10n` ARB workflow with English as the source locale and Arabic as the additional locale. Both `lib/l10n/app_en.arb` and `app_ar.arb` currently contain 2,050 message keys. Localized message batches are merged into these catalogues; generated Dart localization files are regenerated from them.
- Riverpod locale settings provide System default, English and Arabic, persist the selected mode, switch the mounted interface immediately and synchronize with native Android locale state.
- The app applies RTL direction for Arabic while preserving stable storage/domain identifiers, installed third-party app names, Quran typography and existing sacred-source text. Arabic search normalization, digit parsing, ICU plurals and directional gesture handling have regression coverage.
- Flutter screens and supporting services include the launcher, settings, focus/Kahf mode, prayer, Quran, duas, Hadith/library, calendar, tracking, notifications, subscriptions/donations, permissions and supporting dashboards.
- Android has 64 matching source/Arabic resource entries. Native locale handling, Android 13+ per-app language integration, service/notification wording, blocker/alarm UI and Android Settings synchronization are implemented.
- IBM Plex Sans Arabic is bundled with its OFL license. The glossary, language-addition guide, native audit, remaining UI audit and human-review queue are in `docs/localization/`.

## Automated checks completed

| Check | Result |
| --- | --- |
| `flutter pub get` | Passed; dependencies restored. |
| `flutter gen-l10n` | Passed; generated localization sources from the merged ARBs. |
| `python3 tool/check_translations.py` | Passed: 2,050 English messages checked against Arabic; 64 Android resource entries checked for parity, placeholders and Kotlin references. |
| `python3 tool/test_check_translations.py` | Passed: 5 parser regression tests. |
| `flutter test` | Passed: all 46 tests. |
| `flutter analyze` | No analyzer errors; exited nonzero with 55 warning/info findings. These include unused fields/imports, style recommendations and deprecated APIs; resolve or triage before treating analysis as clean. |
| `dart run tool/audit_l10n.dart` | Passed: zero unreviewed UI literals, 15 specific reviewed exemptions, zero stale entries. |
| `flutter build apk --release --no-pub` | Passed: `build/app/outputs/flutter-apk/app-release.apk` (49.5 MB), signed with a temporary one-day QA keystore because this checkout has no release keystore. The temporary key/config were removed. This validates packaging; it is not a Play upload artifact. |

The first attempt to invoke Python's `unittest` module by dotted import failed because the test module expects `tool/` on the import path. Running the test script directly passed all five tests. The first release build also exposed a stale Gradle accessor cache and a missing local keystore; clearing only the disposable Gradle accessor cache and using the temporary QA signing key allowed release packaging to complete.

## Device screenshots and manual checks

An Android 16 handset (`RZCY324E9HF`, Samsung SM-S721B) was visible to Flutter device discovery. The isolated QA harness now checks the `.l10nqa` application ID through a read-only native channel before starting the app, so an accidental run against the production launcher will stop before locale preferences or user data are accessed. The harness has not yet been executed on the handset, and no comparison screenshots are available in `docs/localization/screenshots/`.

The following remain unverified on a running device: screen-by-screen English/Arabic visual review; small/large screens and font scaling; light/dark coverage across the full app; Android per-app language changes; persistence after process termination and reboot; active prayer/filter/blocker notifications; overlays and lock-screen behavior; TalkBack; and startup/performance impact. Do not infer these results from widget tests or resource parity.

## Arabic and religious review still needed

`human-review.md` tracks representative terms and copy requiring native Arabic, product, legal or qualified religious review. Priority areas include Quranic quotation accuracy and references, existing Hadith/Dua source attribution, Nafl/Qada guidance, calculation-method terminology, Arabic plural grammar, donation/payment terms and permission/privacy statements. Existing religious source corpora were preserved; no Quran or Hadith translations were generated from interface text. Automated key parity and ICU checks do not establish translation quality or religious authenticity.

Before release, complete the isolated device run, inspect and retain the generated bilingual screenshots, rerun the release build after resolving the Gradle cache failure, triage analyzer findings, and record reviewer sign-off for the applicable entries in `human-review.md`.
