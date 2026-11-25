# Indonesian UI review

## Actual status on 2026-11-25

The widget harness began executing after the approved runtime elevation. It
produced **two actual settings PNGs**, each visually inspected individually:

| PNG | Observed result |
| --- | --- |
| `screenshots/id_widget_settings_390_dark_100.png` | Indonesian title, language row and visible appearance controls fit their rows; longer banner copy wraps. No visible label clipping in this captured viewport. |
| `screenshots/id_widget_settings_390_dark_100_scrolled.png` | Visible time-format, status-bar and gesture labels wrap/fit. The list scrolls beyond the bottom of the viewport as expected. |

Both captures use a 390 × 844 logical viewport, pixel ratio 1 and text scale 1.0.
They are Flutter **widget captures**, with test storage and platform fixtures,
not Android device screenshots. The capture loop asserts Indonesian locale,
LTR direction and no rendering exception before each image write. These two
images do not establish a complete test pass: the run then stalled during
cleanup and was interrupted. No other planned screenshots were produced.

The first full unit/widget run was interrupted after 60 passes and two failures:
a missing Google Fonts fixture and a duration expectation that incorrectly
expected prose instead of the existing compact unit message. The test-only font
manifest now includes Montserrat and Google Fonts' actual named variants;
`getLauncherApps` also has an explicit native-channel fixture. The compact
Indonesian message remains `2 j 30 mnt`, consistent with its timer-card use and
the glossary. No production font, text size or layout was changed for those
fixture failures.

A later capture compilation attempt failed with disk-full errno 28. Disposable
Android build intermediates were removed while keeping source, data and APK
outputs; the subsequent attempt generated the two PNGs above. Following its
cleanup stall, the harness was hardened to pre-open the real temporary offline
content boxes before fake time, provide the connectivity event-channel fixture,
dispose provider watchers before closing storage, and bound Hive close to ten
seconds. **Those final fixture changes have not been executed.** They are not
presented as a verified resolution of the stall.

The next single-case diagnostic command did not execute: automatic approval
review returned `session_turn_limit_exceeded`, its 20-turn service limit. This
was a review-service failure, not an unsafe-action rejection. The user's existing
runtime authorization was retained; sandbox controls were not bypassed.
Logs are under `/private/tmp/sukoon-indonesian/`:
`flutter-tests-approved.log`, `widget-captures-verified.log` and the initial
`widget-captures.log`. The denied diagnostic command has no execution log.

## Harness capture matrix

`test/indonesian_screenshots_test.dart` defines **26 cases / 40 planned PNGs**.
Ordinary tests do not rewrite images; capturing is opt-in:

```sh
flutter test test/indonesian_screenshots_test.dart --no-pub --reporter expanded --dart-define=UPDATE_INDONESIAN_CAPTURES=true
```

All planned viewports have height 844 and pixel ratio 1. Only the first two
settings captures above currently exist.

| Actual widget / state | 390 px, scale 1.0 | Narrow / enlarged-text cases |
| --- | --- | --- |
| Settings, initial position and after scrolling | Dark; two captures produced | 320 px, scale 1.8, dark; not executed successfully |
| Language dialog | Dark; pending | 320 px, scale 1.5, dark |
| Onboarding, all seven pages | Existing fixed beige palette; pending | 320 px, scale 1.5, same fixed palette |
| Home clock with three fixture favorites | Dark; pending | Not in this harness |
| App drawer/search with five fixture apps | Dark; pending | Not in this harness |
| Focus / Pomodoro, idle | Dark; pending | 320 px, scale 1.8, dark and light |
| Quran surah catalog | Dark; pending | 320 px, scale 1.5, dark and light |
| Dua categories | Dark; pending | 320 px, scale 1.5, dark and light |
| Filtered notification feed | Dark; pending | 320 px, scale 1.5, dark and light |
| Application permissions | Dark; pending | 320 px, scale 1.8, dark |
| Donation | Existing fixed paper palette; pending | 320 px, scale 1.8, fixed palette |
| Privacy policy | Dark; pending | 320 px, scale 1.8, dark |

The harness uses actual persisted appearance preferences for screens offering
light/dark variants. It does not invent light variants for fixed-palette screens.
Filenames use `fixed`, `dark` or `light` accordingly. Existence and hashes of
actual PNGs are measured in `indonesian-coverage.json`, separately from planned
capture counts.

## Fixture boundaries

- Hive data lives in a unique temporary directory per test; shared preferences
  are mocked. Production entry point and user storage are not opened.
- Installed apps/favorites are synthetic Kalender, Kamera, Catatan harian,
  Pesan and Telepon examples. Notification text is an explicit Indonesian test
  reminder. No personal app list, messages or history is shown.
- Launcher, locale, notification, permission, blocker, connectivity and path
  channels are mocked. Granted permission fixtures do not prove Android grants.
  No purchase or external URL is opened.
- Quran catalog uses the real bundled 114-surah index with a provider override.
  No replacement scripture is generated. Verse/source accuracy and remote
  availability are outside this matrix.
- Actual bundled IBM Plex Sans Arabic and Material Icons are loaded, avoiding
  Ahem test squares. Roboto and Google Fonts Inter/Noto Serif/Montserrat requests
  use IBM bytes as offline test substitutes. This does not establish production
  downloadable-font metrics, emoji coverage or exact native typography.
  The donation banner's emoji is not rendered in the first test-font capture;
  production emoji rendering needs device review.
- Bounded pumping accommodates repeating clocks/animations. Settings' offline
  boxes now open before fake time, but the final cleanup changes remain unrun.

## Static verification

The final supported Dart analysis-server scan used a writable temporary cache
and completed with **0 errors, 23 warnings and 37 infos**, including four TODO
notes (33 non-TODO informational diagnostics, comparable to the earlier CLI
count). No diagnostics were reported in the capture harness or the new time-
format/Wisdom tests. This is static evidence, not execution of those tests.

The final literal audit passed: **0 unreviewed UI literals, 15 reviewed and
0 stale exemptions**. Localization generation was independently reproduced in
a temporary project with the exact ARBs/configuration, formatting as a separate
suppressed-analytics command. All four generated Dart files and
`untranslated.json` match the repository byte-for-byte. The normal generator's
child formatter was blocked only when writing its telemetry timestamp outside
the sandbox; that failing command is not labeled a pass.

## Remaining contextual and device review

1. Run one settings case to verify cleanup, then complete the full matrix and
   inspect each PNG at native size. Review all rendering/async exceptions.
2. Check long permission labels, language-dialog rows, seven onboarding pages,
   narrow Quran/Dua cards, notifications, donation buttons, small screens and
   large text scales. Prefer wrapping/scrolling or accurate concise wording;
   do not suppress accessibility scaling or shrink text to force a fit.
3. Expand beyond this first-screen matrix: prayer settings/alarms, prayer and
   qada tracking/analytics, zikir, widget dashboard, Islamic Hub/Wisdom,
   religious readers, app timers/blocker overlays, customization, running or
   paused focus, notification allow-list, dialogs and keyboard overlap.
   The existing device integration harness includes additional major screens,
   but it was not executed on an Android device.
4. Verify English/Arabic regressions and Arabic-to-Indonesian LTR restoration
   in the production font/device. Inspect the source-language notices in actual
   Quran, hadith, dua, Seerah and Wisdom readers. The newly added Wisdom notices
   and their three tests were statically checked but not runtime-verified.
5. Run the isolated `.l10nqa` integration package on Android for system bars,
   permission text, Android 13+ app languages, process/reboot persistence,
   upgrades, notifications/channels, alarm delivery, overlays and launcher
   transitions. No Android device/emulator was available here.
6. Obtain independent native Indonesian linguistic and qualified religious
   review. Automated/agent review does not constitute either human approval.
