# Indonesian native Android localization

## Implemented

- `android/app/src/main/res/values-in/strings.xml`: all **67 native strings and
  three plural resources**, matching the current English resource identifiers.
  `values-in` is the legacy Android Indonesian resource qualifier; Flutter and
  `locales_config.xml` use the canonical language tag `id`.
- Existing `NativeAppLocale` bridge now normalizes `id`, `id-ID`, `id_ID`, `in`,
  and `in-ID` (case-insensitively) to the stored/returned `id` mode. Existing
  `en`/`ar` behavior and unsupported-language fallback are preserved.
- Android 13+ continues to use `LocaleManager.applicationLocales` as the source
  of the explicit per-app selection, including selections made in Android
  Settings. The pre-Android-13 migration now recognizes Indonesian aliases.
- Pre-Android-13 native activities, receivers and background notifications use
  the persisted preference via the existing wrapped resources. The application
  synchronizes resolved preferences on process creation and configuration
  changes, without requiring a running Flutter activity.
- Flutter's shared preference bridge always receives canonical `id`, including
  on Android/Java versions that expose `Locale.language` as `in`.
- Indonesian is LTR; Arabic retains `Configuration.setLayoutDirection` and all
  existing Arabic resources. Native Arabic/English translations were not edited.
- Blocked-app overlays, prayer alarm screens, focus/timer notifications,
  notification filter status, permission explanations and errors use the same
  resource lookup points as existing Arabic support. Native alarm IDs, persisted
  prayer identifiers, scheduling behavior and calculation preferences are intact.

## Notification channel preferences

Current channel IDs remain unchanged. Language changes update only channel names
and descriptions by retrieving the existing `NotificationChannel` and submitting
it again. Sound, importance, vibration, badge preferences and user choices are
not reset. Inactive current channels are also relabeled, so the Android settings
screen does not keep a stale English/Arabic channel name after a language switch.

The metadata-only refresh also includes existing Flutter-created
`prayer_reminder`, `prayer_adhan` and `prayer_alarm_preview` channels. Their six
name/description resources exactly match the corresponding English, Arabic and
Indonesian ARB messages. Missing channels are skipped; a native locale refresh
does not create a Flutter channel or alter its importance/sound configuration.

Legacy channel cleanup deletions have been removed from native channel creation.
The app retains old channels and their settings rather than deleting them during
a localization refresh. It does not recreate current channels under new IDs.

## Linguistic decisions

- Prayer names: Subuh, Zuhur, Asar, Magrib, Isya; sunrise: Terbit; suhoor: Sahur;
  iftar: Berbuka. Prayer reminder copy is ordinary UI encouragement, not an
  attributed Quran/hadith translation. The Indonesian Subuh/Asar copy avoids
  importing unsupported religious ranking claims from the English encouragement.
- Focus: Mode fokus; Kahf: Mode Kahf; DND: Jangan ganggu; adhan: azan.
- Plurals use Indonesian `other`, retaining every `%d`/`%1$s` parameter.
- `app_name = Sukoon` retains the existing product label. `Timer · %1$s` is
  intentionally identical to English because “timer” is also the chosen
  Indonesian technical term. These are the only identical native strings.
- No religious dataset, Arabic verse/supplication, prayer calculation, price,
  currency or purchase behavior was changed.

## Automated checks

Command:

```sh
python3 -m unittest discover -s android/localization -p 'test_*.py' -v
```

Result during implementation: **6 tests passed**. Checks cover complete native
resource parity, nonempty content, exact printf parameters, Indonesian plural
branches, canonical per-app locale declarations, unintended English equality,
cross-language ARB/native channel metadata consistency, and native-refresh
coverage for all Flutter prayer-channel IDs.

The root integration pass owns Kotlin/Flutter compilation and connected-device
tests; this agent did not run concurrent Gradle builds. Resource checks are not
presented as an emulator, reboot, Android Settings, permission or notification
delivery test.

## Device checks still requiring integration evidence

- Android 13+ Settings → App languages → Bahasa Indonesia, and return to system.
- Explicit Indonesian while the device is Arabic, including a cold alarm launch.
- Pre-Android-13 preference persistence and pre-13 to 13 migration.
- Native blocked-app overlay and prayer wake screen at large accessibility scale.
- Channel name changes with a user-selected sound/importance retained.
- Process kill/reboot with timer, filter and prayer notifications active.

The official Android app-language reference supplied by the request is
`https://developer.android.com/guide/topics/resources/app-languages`. This child
agent's web request returned no content, so it does not claim live source
verification; the main research report records source access separately.

Indonesian linguistic and Islamic terminology still require a qualified human
reviewer; automated and agent reviews are not native-speaker or scholarly signoff.
