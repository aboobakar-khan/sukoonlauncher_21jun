# Adding another language

## Current architecture

- `l10n.yaml` configures Flutter's official `gen-l10n` generator. `lib/l10n/app_en.arb` is the source catalogue and `app_ar.arb` is the Arabic catalogue. Generated `app_localizations*.dart` files are build output; never edit them by hand.
- `context.l10n` in `lib/l10n/l10n.dart` accesses the inherited generated localizations. `l10n_labels.dart` maps stable domain keys/enums to translated presentation while preserving existing saved data.
- `localeProvider` stores `AppLocaleMode` and the actual device locale in Riverpod. `setLocaleMode` changes the widget tree immediately and serializes persistence/native synchronization.
- Hive `settings/app_locale_mode` retains the user mode. SharedPreferences uses `app_locale_mode` and `app_resolved_locale` so background Dart isolates can resolve presentation. Neither key replaces or clears other preferences.
- On Android, `NativeAppLocale` reads the matching `flutter.*` SharedPreferences entries. Android 13+ uses `LocaleManager.applicationLocales`; an empty list means System default, and `systemLocales` supplies the real OS language. Existing explicit preferences migrate once.
- `SukoonApplication` synchronizes native preferences on process startup and configuration changes, including background-engine starts. `MainActivity` exposes `getLocaleState`/`setAppLocale` through `com.sukoon.launcher/locale`. Returning from Android Settings triggers provider synchronization.
- `lib/main.dart` binds the effective locale and generated delegates to `MaterialApp`; Flutter supplies `Directionality`. `Intl` and the Hijri date library follow that effective locale.
- Notifications without a `BuildContext` use `loadSavedLocalizations()`, which reloads SharedPreferences. Native services/receivers resolve resources at display time. Stable notification channel IDs and alarm payload keys are preserved.
- IBM Plex Sans Arabic is bundled for UI text. The existing dedicated Quran font/content settings are preserved. No network font request is needed for the Arabic UI.

## Add a locale

1. Copy `app_en.arb` to `lib/l10n/app_<language>.arb`, set `@@locale`, and translate every message. Keep message keys, placeholder names/types and `select` domain values unchanged. Supply appropriate ICU plural forms; `other` is mandatory. Describe new messages and typed placeholders in the English catalogue.
2. Add the language to `AppLocaleMode` (storage value/parser/effective locale), `kSupportedAppLocales`, the language selector labels and `localeModeLabel`. The selector already iterates the enum, so individual feature screens need no changes. Add a self-language name such as العربية and a system-default explanation in every catalogue.
3. Extend `loadSavedLocalizations()` to resolve the additional generated locale for background jobs, retaining English fallback. It currently dispatches the two shipped languages explicitly.
4. Update `NativeAppLocale`'s supported language checks and one-time migration behavior; add the locale to `android/app/src/main/res/xml/locales_config.xml`. Create matching `res/values-<language>/strings.xml` resources. Use Android resource-directory conventions for regional/script variants. Do not change stable channel IDs or persisted prayer names.
5. If the language uses RTL, use Flutter directional padding/alignment and semantic navigation icons. Add script-aware search/index handling to `ArabicTextUtils`/`AppAlphabet` only when relevant. Do not mirror analog clocks or audio playback controls.
6. Bundle a properly licensed font if the existing font does not cover the script, register its license, and review local theme overrides. Keep Quranic typography separate.
7. If the Hijri date package does not support the new locale, retain a documented supported fallback or add a locale-aware month/day presentation mapper. The current Hijri package supports English/Arabic only; blindly setting another language code will fail at runtime.
8. Generate, validate and test using the commands below. Commit the ARB sources, native resources and regenerated Dart files together.

The supported-language setup is centralized; translating a future language does not require touching individual screens. After changing the set of languages, add a regression test for saved mode, device fallback, instant switching, background resolution and Android Settings synchronization.

## Development checks

```sh
flutter pub get
flutter gen-l10n
python3 tool/check_translations.py
python3 -m unittest discover -s tool -p test_check_translations.py
dart run tool/audit_l10n.dart
flutter analyze --no-fatal-infos --no-fatal-warnings
flutter test --no-pub
flutter build apk --release
```

`check_translations.py` rejects missing/extra/duplicate ARB keys, empty values, malformed nested ICU messages, argument/metadata mismatches and changed `select` values. It also validates native resource parity, Java format arguments, Arabic plural categories and Kotlin resource references. Flutter generation remains the final authority on supported ICU syntax.

`audit_l10n.dart` scans Dart AST literals in interface constructors/arguments. Every exemption in `tool/l10n_literal_allowlist.json` requires an explicit review reason. A baseline is an audit aid, not proof that a string is translated. Do not regenerate and accept the baseline to silence newly introduced UI text: put ordinary UI prose into ARB and retain only justified source/proper-name/technical exemptions.

`.github/workflows/localization.yml` runs the contract checks, generator freshness check, literal audit, Dart error analysis and tests using the validated Flutter version. Release signing and Android system UI/device QA remain local release checks; do not commit signing keys.

`tool/l10n_fragments` contains translation batches used while completing this migration. The merged `app_*.arb` catalogues are authoritative; do not introduce another runtime resource loader for these fragments.

## Manual release review

Verify both languages, System default on supported/unsupported device languages, external Android per-app settings, process termination and reboot, active prayer/filter/blocker notifications, alarm/blocked overlays, RTL gestures, mixed-script search, screen readers, small screens, font scaling and light/dark themes. Capture screenshots of actual tested screens. Record unavailable checks explicitly in `coverage-report.md`; passing the source checks cannot certify Android system behavior or native Arabic linguistic quality.

The guarded device harness uses a separate QA application ID. It refuses to change state in the regular installation. Run it with:

```sh
ORG_GRADLE_PROJECT_sukoonQa=true flutter drive --driver=test_driver/localization_driver.dart --target=integration_test/localization_test.dart -d <device-id>
```

This test installation has its own data and does not replace the user's launcher installation. Inspect the driver output and captured screenshots; the harness does not replace permission/lock-screen/reboot QA.

Use `arabic-glossary.md` for terminology and `human-review.md` for the outstanding linguistic/religious review list. Existing religious source content and installed app names are preserved rather than automatically retranslated.

## Font provenance

`assets/fonts/OFL.txt` is the full upstream IBM Plex SIL Open Font License 1.1 from IBM's `plex` repository (`LICENSE.txt`). Downloaded 2026-11-25; SHA-256 `7e6b2818edbd8f6a01ae80641cc8f16a51080d08fb4e532be3a0b6f74adb07da`. Upstream copyright: © 2017 IBM Corp., Reserved Font Name “Plex”.
