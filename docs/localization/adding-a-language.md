# Adding another language

## Current architecture

- `l10n.yaml` configures Flutter's official `gen-l10n` generator. `lib/l10n/app_en.arb` is the source catalogue; `app_ar.arb` and `app_id.arb` are Arabic and Indonesian. Each currently has 2,073 messages. Generated `app_localizations*.dart` files are build output; never edit them by hand.
- `context.l10n` in `lib/l10n/l10n.dart` accesses the inherited generated localizations. `l10n_labels.dart` maps stable domain keys/enums to translated presentation while preserving existing saved data.
- `localeProvider` stores `AppLocaleMode` and the actual device locale in Riverpod. `setLocaleMode` changes the widget tree immediately and serializes persistence/native synchronization.
- Hive `settings/app_locale_mode` retains the user mode. SharedPreferences uses `app_locale_mode` and `app_resolved_locale` so background Dart isolates can resolve presentation. Neither key replaces or clears other preferences.
- On Android, `NativeAppLocale` reads the matching `flutter.*` SharedPreferences entries. Android 13+ uses `LocaleManager.applicationLocales`; an empty list means System default, and `systemLocales` supplies the real OS language. Existing explicit preferences migrate once.
- `SukoonApplication` synchronizes native preferences on process startup and configuration changes, including background-engine starts. `MainActivity` exposes `getLocaleState`/`setAppLocale` through `com.sukoon.launcher/locale`. Returning from Android Settings triggers provider synchronization.
- `lib/main.dart` binds the effective locale and generated delegates to `MaterialApp`; Flutter supplies `Directionality`. `Intl` follows the effective locale and the Hijri package remains in one of its supported language modes.
- `canonicalLanguageCode` in `lib/l10n/locale_support.dart` normalizes tags before lookup. Indonesian uses canonical `id` in Flutter, saved modes and Android's locale configuration; legacy Android `in` and regional `id-ID`/`id_ID` inputs resolve to `id`. Native Android translations live in `values-in`, following Android's legacy resource qualifier.
- `lib/l10n/locale_formats.dart` formats presentation numbers/percentages with `intl` and supplies localized Hijri month labels. `timeFormatProvider` preserves an explicit 12/24-hour preference and otherwise follows the system. Language selection does not set a location, timezone, prayer calculation method, payment amount or currency.
- Notifications without a `BuildContext` use `loadSavedLocalizations()`, which reloads SharedPreferences. Native services/receivers resolve resources at display time. Stable notification channel IDs and alarm payload keys are preserved.
- IBM Plex Sans Arabic is bundled for UI text. The existing dedicated Quran font/content settings are preserved. No network font request is needed for the Arabic UI.

## Add a locale

1. Copy `app_en.arb` to `lib/l10n/app_<language>.arb`, set `@@locale`, and translate every message. Keep message keys, placeholder names/types and `select` domain values unchanged. Supply appropriate ICU plural forms; `other` is mandatory. Describe new messages and typed placeholders in the English catalogue.
2. Add the language to `AppLocaleMode` (storage value/parser/effective locale), `kSupportedAppLocales`, the language selector labels and `localeModeLabel`. The selector already iterates the enum, so individual feature screens need no changes. Add a self-language name such as العربية and a system-default explanation in every catalogue.
3. Extend `loadSavedLocalizations()` to resolve the additional generated locale for background jobs, retaining English fallback. It currently dispatches English, Arabic and Indonesian explicitly. Initialize `intl` date symbols where needed and test background preference reloads as well as mounted widgets.
4. Update `NativeAppLocale`'s supported language checks and one-time migration behavior; add the locale to `android/app/src/main/res/xml/locales_config.xml`. Create matching `res/values-<language>/strings.xml` resources. Use Android resource-directory conventions for regional/script variants. Do not change stable channel IDs or persisted prayer names.
5. If the language uses RTL, use Flutter directional padding/alignment and semantic navigation icons. Add script-aware search/index handling to `ArabicTextUtils`/`AppAlphabet` only when relevant. Do not mirror analog clocks or audio playback controls.
6. Bundle a properly licensed font if the existing font does not cover the script, register its license, and review local theme overrides. Keep Quranic typography separate.
7. If the Hijri date package does not support the new locale, retain a documented supported fallback or add a locale-aware month/day presentation mapper. The current Hijri package supports English/Arabic only; Indonesian keeps the package in a supported mode and uses ARB Hijri month labels through `locale_formats.dart`. Do not blindly pass an unsupported language code into the package.
8. Generate, validate and test using the commands below. Commit the ARB sources, native resources and regenerated Dart files together.

The supported-language setup is centralized; translating a future language does not require touching individual screens. After changing the set of languages, add a regression test for saved mode, device fallback, instant switching, background resolution and Android Settings synchronization.

## Development checks

```sh
flutter pub get
flutter gen-l10n
python3 tool/check_translations.py
python3 -m unittest discover -s tool -p test_check_translations.py
python3 -m unittest discover -s android/localization -p 'test_*.py' -v
dart run tool/audit_l10n.dart
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test --no-pub
flutter build apk --release
```

`check_translations.py` rejects missing/extra/duplicate ARB keys, empty values, malformed nested ICU messages, argument/metadata mismatches and changed `select` values. It also validates native resource parity, Java format arguments, Arabic plural categories and Kotlin resource references. Indonesian checks reject unexpected unchanged English, stale shared-term exceptions, undocumented source fallbacks, changed Arabic codepoints and lost explicit plural counts. Maintain each exception's reason in `tool/indonesian_translation_exceptions.json`; an identical proper name or valid loanword is different from an untranslated sentence. Flutter generation remains the final authority on supported ICU syntax.

`audit_l10n.dart` scans Dart AST literals in interface constructors/arguments. Every exemption in `tool/l10n_literal_allowlist.json` requires an explicit review reason. A baseline is an audit aid, not proof that a string is translated. Do not regenerate and accept the baseline to silence newly introduced UI text: put ordinary UI prose into ARB and retain only justified source/proper-name/technical exemptions.

`.github/workflows/localization.yml` runs the contract checks, generator freshness check, literal audit, Dart error analysis and tests using the validated Flutter version. Release signing and Android system UI/device QA remain local release checks; do not commit signing keys.

`tool/l10n_fragments` contains translation batches used while completing this migration. The merged `app_*.arb` catalogues are authoritative; do not introduce another runtime resource loader for these fragments.

## Manual release review

Verify all three languages and each transition, System default on supported/unsupported device languages, external Android per-app settings, process termination and reboot, active prayer/filter/blocker notifications, alarm/blocked overlays, RTL gestures, mixed-script search, screen readers, small screens, font scaling and light/dark themes. For Indonesian, cover WIB/WITA/WIT date boundaries while keeping location and calculation preferences independent of language. A timezone boundary unit test does not establish prayer calculation accuracy; compare actual schedules with recognized local references separately. Capture screenshots of actual tested screens. Record unavailable checks explicitly in the relevant coverage report; passing source checks cannot certify Android system behavior or native linguistic quality.

The guarded device harness uses a separate QA application ID. It refuses to change state in the regular installation. Run it with:

```sh
ORG_GRADLE_PROJECT_sukoonQa=true flutter drive --driver=test_driver/localization_driver.dart --target=integration_test/localization_test.dart -d <device-id>
```

This test installation has its own data and does not replace the user's launcher installation. Inspect the driver output and captured screenshots; the harness does not replace permission/lock-screen/reboot QA.

The Indonesian widget harness runs without a device, using temporary storage and mocked native channels:

```sh
flutter test test/indonesian_screenshots_test.dart --no-pub --reporter expanded --dart-define=UPDATE_INDONESIAN_CAPTURES=true
python3 tool/report_indonesian_coverage.py
```

The harness writes `docs/localization/screenshots/id_widget_*.png` only when the define is enabled. Inspect every produced image and retain layout failures until fixed; screenshot creation alone is not a visual pass. Test-only font substitutions and the exact capture matrix are described in `indonesian-ui-review.md`. The coverage generator measures catalogue parity, original ARB/asset preservation against `codex/publish-sukoon24nov`, PNG inventory and draft store-copy lengths. It preserves explicitly recorded runtime outcomes in `indonesian-coverage.json`; update those outcomes only from actual logs. It does not run tests or infer device results.

Use `arabic-glossary.md` and `indonesian-glossary.md` for terminology, `human-review.md` for Arabic review, and the Indonesian linguistic/content review documents for Indonesian review. Existing religious source content, citations and installed app names are preserved. Do not generate translations of sacred datasets from UI copy. Verify provenance and redistribution rights before bundling a new corpus. `ReligiousContentNotice` labels known English fallbacks or unknown source languages; Quran display metadata must describe the actual response edition, not merely the requested language. Review `indonesian-content-fallbacks.md` before extending these paths.

## Font provenance

`assets/fonts/OFL.txt` is the full upstream IBM Plex SIL Open Font License 1.1 from IBM's `plex` repository (`LICENSE.txt`). Downloaded 2026-11-25; SHA-256 `7e6b2818edbd8f6a01ae80641cc8f16a51080d08fb4e532be3a0b6f74adb07da`. Upstream copyright: © 2017 IBM Corp., Reserved Font Name “Plex”.
