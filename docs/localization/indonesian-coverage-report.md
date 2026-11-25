# Indonesian localization coverage

Recorded on 2026-11-25. The accompanying `indonesian-coverage.json` contains
measured catalogue counts, hashes, preservation checks and screenshot inventory.
Regenerate those measurements with `python3 tool/report_indonesian_coverage.py`.
Recorded runtime outcomes must be updated from actual logs, not from the presence
of a test or build command.

**Final status: implementation and static checks are complete; runtime release
validation is incomplete.** The full Flutter suite and capture matrix have not
passed, device/human review remains outstanding, and a signed final-source APK
has not been produced. The exact completed and blocked checks follow.

## Measured resource coverage

| Measurement | Result |
| --- | --- |
| English source / Arabic / Indonesian ARB message keys | 2,073 / 2,073 / 2,073 |
| Missing / extra / empty Indonesian messages | 0 / 0 / 0 |
| Indonesian resource-key coverage | 100% of the current English catalogue |
| Deliberately identical source terms | 73 reviewed proper names, technical terms, valid loanwords or compact labels |
| Explicit English religious-source fallbacks in ARB | 6, each visibly labeled and listed in `tool/indonesian_translation_exceptions.json` |
| Nonidentical messages excluding those six fallbacks | 1,994 |
| Android English / Arabic / Indonesian resource entries | 70 / 70 / 70: 67 strings and three plural resources per locale |
| Original English / Arabic entries including metadata | 2,224 / 2,054 preserved; zero changed or removed; 23 messages added to each catalogue |

Resource-key coverage measures interface-resource completeness. It does not mean
that every religious dataset is translated, that every screen has been exercised,
or that a qualified native speaker has approved the wording. The original 2,050
English and Arabic messages remain intact. English remains the source catalogue.

## Implementation scope

- **Language state:** System default, English, العربية and Bahasa Indonesia;
  canonical `id`; regional and legacy `in` aliases; Riverpod mounted-tree
  switching; Hive/SharedPreferences persistence and background reloads; native
  Android per-app synchronization. Indonesian is LTR and Arabic retains RTL.
- **Interface:** launcher/home, app drawer/search/alphabet, onboarding,
  customization/settings, focus/Pomodoro/Kahf, app timers/blocking, notifications,
  permissions, usage/dashboard widgets, prayer/fasting/qada/zikir, Quran,
  duas/hadith/library, calendar, donation/privacy and related dialogs/services
  draw their localized labels from the shared catalogue. Screen coverage is
  separately bounded by the test/screenshot matrix below.
- **Regional presentation:** Indonesian decimal/percentage formatting and Hijri
  month labels; date/time/relative-duration messages; word-clock presentation;
  system or explicitly saved 12/24-hour time. The date-boundary unit fixture
  covers Asia/Jakarta, Asia/Makassar and Asia/Jayapura. Language does not select a
  geographic location, prayer method, timezone, payment amount or currency.
- **Native Android:** `values-in`, canonical `id` per-app declaration, wrapped
  resources for receivers/services/overlays and metadata-only channel refresh.
  Current and old channel IDs/settings are retained. Resource tests cannot
  establish notification delivery while the app is stopped.
- **Search:** common Indonesian religious spellings normalize for matching
  without relabeling actual installed app names or changing alphabet indexing.
- **Source content:** Arabic sacred text/citations and pre-existing assets are
  preserved. Quran response metadata describes the actual translation language.
  Unknown or English source content receives an appropriate notice. UI locale,
  Quran edition and library reader language remain separate settings.
  Islamic Hub Wisdom card/detail also retain the bundled English text and
  attribution with an Indonesian source-language notice.

## Verification results

| Check | Actual result in this continuation |
| --- | --- |
| `python3 tool/check_translations.py` | Passed: 2,073 keys, reviewed exceptions, ICU/placeholder contracts, native parity and Kotlin references |
| `python3 -m unittest discover -s tool -p test_check_translations.py -v` | Passed: 10/10 |
| `python3 -m unittest discover -s android/localization -p 'test_*.py' -v` | Passed: 6/6 |
| Localization generation | Equivalent isolated generation plus direct formatting reproduced all four generated Dart files and `untranslated.json` byte-for-byte. The normal root command wrote files but exited with a child formatter telemetry permission error; it is not reported as a clean command pass. |
| Literal audit | Final direct Dart run passed: zero unreviewed UI literals, 15 reviewed literals, zero stale exemptions |
| Flutter unit/widget suite | Initial run interrupted after 60 passed and two failed. Test-fixture/expectation fixes were made, but no passing rerun was obtained before the approval service limit. |
| Indonesian screenshot harness | Retry produced two actual settings PNGs, then hung during cleanup and was interrupted. The full 26-case/40-capture matrix did not finish. |
| Dart analysis | Final whole-root analysis completed: zero errors, 23 warnings, 37 infos (four TODO-only notes; 33 other infos). No diagnostics in the new/edited screenshot, time-format or Wisdom tests, or `launcher_shell.dart`. |
| Android release build | Compilation/resource shrinking passed. Standard packaging is blocked by the missing release `storeFile`. An unsigned release QA APK was successfully packaged with a temporary Gradle init script; see below. |
| Original resources/assets and `git diff --check` | Passed: all original ARB values/metadata and 46 baseline assets unchanged; original native English/Arabic resources preserved; all 525 baseline paths remain; final whitespace check clean |

The Python parser tests cover duplicate keys, nested ICU, placeholder integrity,
explicit zero branches, preserved Arabic codepoints and unexpected English
fallback rejection. Native tests cover all resources, printf parameters, plural
forms, canonical per-app tags and Flutter/native channel metadata agreement.
These are source-contract checks, not a running Android or language-quality pass.

The standard analysis CLI could not create its home-directory state under the
sandbox. Running the same SDK's supported stdio analysis server with its normal
`--cache` option pointing to `/private/tmp/sukoon-indonesian/analyzer-cache`
completed whole-root analysis. The recorded diagnostics are in
`/private/tmp/sukoon-indonesian/dart-analysis-final.json`; this is not represented
as a passing standard `flutter analyze` invocation. Existing warning/info debt
remains and a zero-error result is not a warning-free analysis pass.

For generation, a temporary isolated copy used the exact same ARBs and generator
configuration with only automatic formatting disabled; direct formatting then
produced byte-identical output. Evidence is in
`/private/tmp/sukoon-indonesian/generation-comparison.json`,
`gen-l10n-isolated.log` and `gen-format-isolated.log` in the same directory. The
final literal audit log is `/private/tmp/sukoon-indonesian/literal-audit-final.log`.

Elevated execution did run in this continuation. The initial suite exposed a
missing test-only Google Fonts alias and an incorrect compact-duration test
expectation; those fixtures were corrected. A later compiler attempt exhausted
temporary disk space before execution; after recovery, the capture retry wrote
two PNGs before hanging during teardown. No passing full-suite or screenshot
rerun is asserted. The next elevated single-test attempt did not execute because
the automatic approval service returned `session_turn_limit_exceeded` (its
20-turn service limit). This was a service limit, not an unsafe-action rejection;
existing user authorization remained valid. No sandbox controls were bypassed.

The final capture harness also preopens real offline-content fixture boxes,
mocks the connectivity event channel, disposes the provider container before
Hive closure and bounds closure with a ten-second timeout. These stabilization
changes passed static analysis but were not rerun. Seven dedicated time-format
tests and three Wisdom source-notice tests were added and analyzed; their
Flutter execution remains blocked. Time-format fixtures cover the runner's
actual system convention and both stored user choices, not synthetic execution
of both operating-system system settings. The existing duration assertion now
matches the intended compact Indonesian label `2 j 30 mnt`; production wording
was not changed to satisfy the test.

### Android packaging evidence

The standard Flutter release build reached `:app:packageRelease` after Kotlin/
Java compilation, AAPT resource processing and R8, then failed because the local
release signing configuration has no `storeFile`. No release `key.properties`
or keystore was supplied. The build initially exposed a stale development-only
`IntegrationTestPlugin` registrant; normal Flutter dependency generation restored
the registrant without changing package versions or production source code.

An approved follow-up used a temporary Gradle init script outside the repository
to remove signing only for that QA invocation. It packaged an **unsigned** release
APK successfully in 47 seconds (674 tasks). Repository signing configuration was
not edited. The artifact is:

- Path: `build/app/outputs/apk/release/app-release-unsigned.apk`
- Size: 49,795,272 bytes
- SHA-256: `2bdefbb38883bb465aa323448378e7a94c0d59f0a4387310cde200845973ed35`
- Package/version: `com.sukoon.launcher`, `1.2.6+40`; min SDK 24, target SDK 36
- AAPT inspection includes Indonesian `id`/legacy `in` and Arabic resources.
- `apksigner verify` fails as expected because the APK is unsigned. It is not an
  installable production or store-upload artifact. A real release signing key
  remains a packaging requirement.

Logs: `/private/tmp/sukoon-indonesian/release-build-regenerated.log` and
`/private/tmp/sukoon-indonesian/release-build-unsigned-qa-resumed.log`.

The APK above predates a later launcher Wisdom source-language-notice fix. It
therefore proves release compilation/unsigned packaging for that earlier source
snapshot, not for the final source tree. Rebuild after runtime approval service
access is restored and a final source review is complete.

## Screenshot and visual coverage

`test/indonesian_screenshots_test.dart` has 26 cases and 40 planned captures across
12 screen/state families: settings, language dialog, seven onboarding pages, home, app drawer,
focus timer, Quran catalogue, dua categories, notifications, permissions,
donation and privacy. The matrix includes 390-pixel normal text, 320-pixel text
scales 1.5/1.8, and real light/dark variants where offered. Settings includes a
scrolled view. The generated JSON inventories only PNG files that actually exist.

Only two settings PNGs were produced before the interrupted run. No full visual
pass is asserted; the remaining planned screens have no successful capture run.
The two actual 390-pixel, scale-1.0 initial/scrolled settings images were inspected
individually: visible Indonesian labels fit without observed clipping. This
limited result does not validate narrow screens, larger accessibility scales,
other screens, production font metrics or the unexecuted harness stabilization.
Some decorative emoji are missing in the widget font fixture, an explicit visual
fidelity limitation retained in the UI review.
`indonesian-ui-review.md` records the capture boundaries and individual review
outcomes. These are actual Flutter widget renders with temporary storage,
synthetic app/notification fixtures and mocked platform channels. Some requested
fonts use the bundled IBM font as a test-only offline substitute. They are not
Android device, system dialog, notification-shade, lock-screen or store images.

## Religious and linguistic review

The independent automated linguistic and terminology passes are recorded in
`indonesian-linguistic-review.md` and `indonesian-content-review.md`; terminology
is centralized in `indonesian-glossary.md`. Neither pass constitutes human
native-speaker or scholarly approval.

Six pre-existing English religious-source excerpts/claims remain verbatim behind
Indonesian source labels: `sessionTimerQuranQuote`,
`sessionTimerExtendedWarning`, `prayerNafilIshraqDesc`,
`prayerNafilAwwabinDesc`, `bismillahMeaning` and `libraryContentLabel62`.
`indonesian-content-fallbacks.md` also maps source notices in Quran/tafsir,
dua/hadith, Seerah, Wisdom and donation readers. A reader-language picker does not prove
the fetched source matches it.

No verified redistribution permission was established for an Indonesian sacred
corpus, so none was bundled or invented. A qualified Indonesian-speaking Muslim
reviewer must review sensitive qada/sunah terminology, source claims/grades,
citations, fallback excerpts and any future dataset/license choice. Native
Indonesian review of interface concision, permission/privacy wording and payment
language also remains outstanding.

## Store materials

`id-play-store.md` supplies an unpublished title, short/full description,
screenshot captions, release notes, onboarding editorial copy and FAQ. Measured
Unicode codepoint lengths are 28/30 for the title, 74/80 for the short description
and 2,362/4,000 for the full description. No store listing has been submitted.
The draft explicitly separates UI language from religious-source availability,
payment currency and prayer calculations. Check the final text in Play Console
when preparing an actual release.

## Remaining release checks

- An Android emulator/physical device was unavailable for this continuation.
  Android 13+ Settings changes, process termination/reboot persistence, upgrades
  from an installed earlier app, notification delivery with Flutter stopped,
  alarms, overlays, filtering and launcher/system transitions require device QA.
- Date-boundary unit coverage is not an accuracy comparison of real prayer
  schedules. Compare configured locations/methods with recognized Indonesian
  references in WIB, WITA and WIT; do not silently change calculation behavior.
- Complete all-screen visual review with production fonts, TalkBack, keyboard
  overlap, long real app names, running focus states, actual religious readers,
  native permission screens and additional device dimensions/themes.
- No startup, frame-time, memory, battery or background reliability benchmark
  was completed. Offline ARBs introduce no runtime translation service, but this
  architectural property is not a measured performance regression result.
- Obtain native Indonesian and qualified religious review. Maintain the
  documented source fallbacks until provenance, rights and review are resolved.
- Restore an available runtime approval service, rerun all tests and the complete
  capture matrix, inspect every resulting image, rebuild the final source tree,
  and supply the real release keystore for signed production packaging. The
  existing user approval does not remove the service's execution limit.

No commit, push or store publication is part of this continuation. The older
English/Arabic `coverage-report.md` describes a prior checkpoint and must not be
read as a fresh Indonesian device/build validation.
