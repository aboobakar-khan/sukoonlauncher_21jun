# Native Android localization audit

## Implemented

- `values/strings.xml` and `values-ar/strings.xml` contain matching English and Arabic resources, including Arabic plural categories.
- `NativeAppLocale` resolves the saved pre-Android-13 mode or Android 13+ `LocaleManager.applicationLocales`; `systemLocales` provides the actual device language, avoiding an app-language loop when choosing System default.
- `locales_config.xml` exposes English and Arabic in supported Android per-app language settings. The manifest enables RTL.
- `SukoonApplication` synchronizes native preferences before background Flutter engines start and refreshes live service notification text after system locale changes.
- A locale method channel synchronizes in-app choices and external Android Settings changes. Native alarm, blocker and filter notifications resolve resources at display time, including after reboot or cold start.
- Existing notification-channel identifiers are retained; channel display names/descriptions update without resetting the user's channel importance or sound settings.
- Prayer-name intent payloads, alarm request codes and persistent domain keys remain English machine keys. Only presentation is localized.
- Prayer alarm controls/hints, blocking overlay motivations/buttons, device administrator explanation, DND rule name, notification listener label and native platform-channel error messages use resources.
- Blocking/alarm activities receive a localized configuration, RTL layout direction, Arabic-safe letter spacing and directional button margins.
- Installed application names are preserved. Timer notifications isolate mixed-direction app names with Android `BidiFormatter`.
- Flutter locale provider observes resume and locale changes, serializes rapid preference changes, and updates both `Intl` and Hijri calendar locale.
- Background Dart localization reloads preferences and avoids a stale resolved-Arabic value overriding current system-default English.

## Verification

- XML parsing and native resource-reference check: 64 resource entries in each locale; all referenced string/plural identifiers exist.
- Added locale provider, Arabic alphabet, Arabic installed-app search and mirrored edge-gesture regression tests. Root validation records actual Flutter/Android execution results in `coverage-report.md`.
- Static inspection: main launcher `PageView` and its indicator both inherit `Directionality`, so their page ordering mirrors together; clocks and physical volume/power controls remain unchanged.

## Human review

- Review native Arabic motivation/permission wording in the running UI for local editorial preference and TalkBack pronunciation.
- Review native prayer reminder copy as editorial devotional prose. It is not Quranic text, a hadith translation, or a religious ruling.
- Verify OS Settings per-app language transitions, active foreground-service notifications and lock-screen overlays on Android 12 and Android 13+ devices; automated Dart tests cannot exercise Android system UI.
- The accessibility service is intentionally absent in the existing application (the Kotlin file is only a placeholder). Its legacy explanatory resources are localized, without re-enabling that removed permission.
- Existing curated wisdom/library religious source content and references are preserved; no Quranic text was generated or paraphrased.
