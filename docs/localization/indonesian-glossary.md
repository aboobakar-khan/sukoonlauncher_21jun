# Indonesian localization glossary and review notes

Status: implementation translation, not a claim of native-speaker, legal,
accessibility, or Islamic scholarly approval. The source for the first resource
half is the existing English ARB export: 1,025 messages, `appTitle` through
`prayerAnalyticsSaveStreakHint`. English ARB metadata is retained by the merge
step rather than translated as UI text. No Arabic dataset or religious
translation dataset is changed by this glossary or the translation resource.

## Voice and spelling

- Use concise, modern Indonesian and sentence case, including section labels.
- Address the reader as **Anda** where needed; omit the pronoun when the action
  is clear. Avoid switching to *kamu*.
- Prefer direct action labels: **Simpan**, **Hapus**, **Lanjutkan**, **Aktifkan**,
  **Nonaktifkan**, **Izinkan akses**, **Coba lagi**, **Atur ulang**.
- Use **Pengaturan** consistently for settings; **layar utama** for home screen;
  **peluncur** for a generic launcher, while preserving **Sukoon Launcher**.
- Keep names, acronyms, familiar Indonesian loanwords, and official institution
  labels where translation could alter identity. Examples include Android,
  WhatsApp, GPS, AI, LED, Pomodoro, Sukoon Foundation, and Sealed Nectar.
- Use **jam**, **menit**, **detik** in prose. Compact duration units are **j**,
  **mnt**, **dtk**, separated from the number. Indonesian does not add an English
  plural suffix. Preserve ICU arguments and selectors exactly.
- Use **Sen, Sel, Rab, Kam, Jum, Sab, Min** for short weekdays. One-letter weekday
  labels are **S, S, R, K, J, S, M** and depend on their ordered calendar context.
- Language choices use their own language names: **English**, **العربية**,
  **Bahasa Indonesia**. Existing Arabic text must remain byte-for-byte intact.
- UI words that are already valid Indonesian may match English, for example
  Total, Edit, Digital, Analog, Modern, Retro, Media, Web, Serif, and Wallpaper.
  This is intentional, not a translation gap.

## Core and religious terms

| Source concept | Indonesian | Usage note |
| --- | --- | --- |
| Salah / prayer / namaz | salat | Never *sholat* in UI prose. |
| Fajr | Subuh | Compact prayer label: SUB. |
| Dhuhr | Zuhur | Compact prayer label: ZUH. |
| Asr | Asar | Compact prayer label: ASR. |
| Maghrib | Magrib | Compact prayer label: MAG. |
| Isha | Isya | Compact prayer label: ISY. |
| Sunrise | Terbit | A solar event, not an additional obligatory prayer. |
| Adhan | azan | **Suara azan** for audio; **alarm salat** for alarm feature. |
| Dhikr / adhkar | zikir | Use the same root throughout the interface. |
| Quran / Qur'an | Al-Qur'an | Keep this apostrophe and hyphenation consistent. |
| Ayah | ayat | UI label only; never generate or rewrite scripture. |
| Hadith | hadis | Keep collection and author names recognizable. |
| Dua | doa | **Doa dan zikir** for the combined screen. |
| Tafseer | tafsir | Does not imply an Indonesian tafsir dataset is available. |
| Seerah | sirah | Preserve the named book **Sealed Nectar**. |
| Qadha / qada | qada | Generic tab: **Qada**. |
| Qadha tracker | Catatan qada salat | User-specified feature name; use consistently. |
| Prayer tracker | Catatan salat | Does not judge validity or acceptance of worship. |
| Nafil / voluntary prayer | salat sunah | Short badge: **Sunah**. |
| Tahajjud | Tahajud | Indonesian prayer label. |
| Ishraq | Isyraq | Requires religious/native terminology review before release. |
| Chasht / Duha | Duha | Expanded source label becomes **Duha (Chasht)**. |
| Awwabin | Awabin | Requires religious/native terminology review before release. |
| Shafi'i | Syafi'i | Calculation-school label; calculation behavior is unchanged. |
| Hanafi | Hanafi | Proper school name. |
| Suhoor | sahur | A meal label; do not imply a new fasting rule. |
| Iftar | berbuka | Short countdown label. |
| Ramadan | Ramadan | Preserve the proper month name. |
| Sadaqah | sedekah | **Sedekah jariah** for sadaqah jariyah. |
| Inshallah | Insyaallah | Wallpaper title transliteration, not new sacred content. |
| Mashaallah | Masyaallah | Celebration badge spelling. |
| Assalamu Alaikum | Assalamu'alaikum | Greeting transliteration, not a translated quotation. |
| Focus / focus mode | Mode fokus | Feature name; running state: **Sedang fokus**. |
| Zen / Kahf mode | Mode tenang | User-specified feature name; do not split one feature into two. |
| Deen mode | Mode ibadah | Distinct from Mode fokus and Mode tenang. |
| Academic doubt | pertanyaan pelajaran | Short contextual label: **pertanyaan**; not theological doubt. |
| Streak | hari beruntun | A usage metric, not a religious assessment. |
| Notifications | notifikasi | A held notification is **notifikasi tertahan**. |
| Do Not Disturb | Jangan ganggu | Android feature name; confirm OEM-specific system wording. |
| Display over other apps | Tampil di atas aplikasi lain | Android permission wording can vary by OEM. |
| Usage access | Akses penggunaan | Android permission label. |
| Wallpaper | wallpaper | Familiar Indonesian Android UI loanword. |
| App blocker | pemblokir aplikasi | A block rule is **aturan blokir**. |
| Charity log | catatan sedekah | Financial amounts and currencies must not be converted by translation. |

## Sacred text and explicitly labeled source-language fallbacks

No new Indonesian scripture or hadith translation has been composed for the
first half. Two English source quotations are retained verbatim, including
references, with the visible label **Terjemahan sumber (Inggris):**. Surrounding
interface text is translated into Indonesian.

| Resource key | Handling | Review requirement |
| --- | --- | --- |
| `sessionTimerQuranQuote` | Exact English quotation and Surah Ar-Ra'd (13:28) reference retained after the source-language label. | Replace only with an authorized, attributed Indonesian translation after textual verification; check the longer labeled text in the actual sheet. |
| `sessionTimerExtendedWarning` | Extension-count ICU message translated; exact English Al-An'am (6:141) quotation retained after the source-language label. | Verify the source excerpt and reference, secure authorized Indonesian text if desired, and test wrapping with a multi-digit count. |

The source of those English excerpts is not identified in the resource. This
work does not assign them to Kemenag or any other publisher. The label explicitly
communicates that the retained English is source translation content rather
than an Indonesian translation. Religious content from API responses and
bundled datasets remains subject to the application's broader fallback policy.

`languageArabic` is the only message in this half containing Arabic-script text;
its existing **العربية** value is preserved exactly. Devotional but unquoted UI
copy is translated from English, with sensitive examples listed below. This is
distinct from adding or editing authentic Arabic text or a scripture dataset.

## Sensitive human-review queue and English source issues

These are review tasks, not claims of completed approval:

1. **Devotional and doctrinal copy:** `notifPrayerMsgFajr` repeats the source's
   superlative that this is the prayer most beloved to Allah, without a citation.
   `notifPrayerMsgAsr` refers to witnessing angels without a citation.
   `islamicGreetingAsr` identifies Asar as the middle prayer. These are faithful
   translations of pre-existing source claims, not independently authenticated
   religious rulings. A qualified reviewer should approve or amend the source
   and all locales together. Other translated devotional editorial copy includes
   `notifPrayerMsgDhuhr`, `notifPrayerMsgMaghrib`, `notifPrayerMsgIsha`,
   `islamicGreeting*`, `wisdomAllahKnowsBest`, and `celebrationSubtitle`.
2. **Prayer terminology and method presentation:** Review Isyraq, Awabin,
   Duha/Chasht, Syafi'i, Hijriah, and the compact prayer labels with an Indonesian
   Muslim reader. Institution names in `calcMethod*` remain identifiable proper
   names. The English method list has no Indonesian Kemenag entry; translation
   must not rename an existing method to Kemenag or imply local mosque agreement.
   Confirm actual prayer times against the user's chosen local reference.
3. **Privacy, permissions, and reliability assertions:** The English source
   includes absolute claims such as no uploads, no collection, no battery effect,
   and alarms at the exact second in `permissionsBatteryNoteBody`,
   `permNotificationPurpose`, `permExactAlarmPurpose`, `permOverlayConcern`,
   `permUsagePurpose`, `permDndPurpose`, `permBatteryPurpose`,
   `permBatteryConcern`, `zenPermPrivacyNote`, `notifAccessPrivacy`,
   `appTimerPrivacyNote`, and `appTimerOnDeviceOnly`. Translation preserves their
   intended meaning; a platform/privacy review must confirm the underlying
   behavior. The wording itself is not evidence that those claims are true.
4. **Different current English feature limits:** Settings/onboarding advertise
   7 favorite apps while `favoritesSelectedCount` and `favoritesMaxReached`
   refer to 10. Onboarding mentions 6 clock styles while the resource names more
   than 6. These source inconsistencies are preserved rather than silently
   changing feature counts in one locale.
5. **Alarm mode inconsistency in English:** `notifChannelPrayerReminderDesc`
   says system sound, while `salahModeNotifyDescLong` and
   `salahModeNotifyDescShort` describe a silent notification. The implementation
   owner should reconcile those claims after checking Android channel behavior.
6. **Source numeric claims and prices:** The onboarding average of 96 unlocks,
   the 5–775 minute duration range, reminder/feature counts, and Premium claims
   come from the source. Localization does not verify studies, change pricing,
   remove paywalls, or create new entitlements.
7. **Native wording and layout:** Verify Indonesian Android permission prompts
   on supported OS/OEM versions, notification channel names, app-blocking
   overlays, 12/24-hour examples, the source-language quotation labels, dynamic
   error strings, and large-font wrapping. Proper nouns and source labels are
   intentionally not all translated.

## Resource-level checks performed for the first half

- Exact key parity: 1,025 source message keys and 1,025 Indonesian keys; no missing
  or extra message keys.
- JSON parses successfully and all values are non-empty strings.
- Placeholder names and occurrence counts match the English source.
- ICU plural selectors and order are preserved; braces are balanced and counts
  match. English `=1` branches remain for generator compatibility; Indonesian
  noun forms do not add an English plural suffix.
- Existing Arabic-script text is unchanged, and the two deliberate English
  quotation fallbacks are explicitly labeled and enumerated above.
- These checks are resource-level verification. They do not substitute for
  Flutter generation, widget tests, screenshots, a release build, or human
  linguistic and scholarly review.

## Additional reviewed interface terms

Use **luring** for offline, **Bawaan** for a default option, **nilai** for the rate-app action, and **Jadwal salat** for a prayer schedule feature. The system-language option is **Ikuti bahasa sistem**.
