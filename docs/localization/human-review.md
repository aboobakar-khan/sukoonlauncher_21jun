# Arabic human review queue

This is a targeted review list, not a claim that a native Arabic reviewer or religious scholar has approved the application. Source checks and automated tests do not replace the following reviews.

| Area / representative keys | Review needed |
| --- | --- |
| Nafl guide: `prayerNafilIshraqDesc`, `prayerNafilAwwabinTime`, `prayerNafilAwwabinDesc`, `prayerNafilChashtDesc` | Qualified religious review of cited rewards, conditions, timing and regional use of “Awwabin”. The original application distinguishes after-Maghrib Awwabin from Duha; localization preserves those existing tracking records and does not decide between differing traditions. |
| Quranic quotations in interface messages, especially `sessionTimerExtendedWarning` | Verify the exact Arabic text, orthography and verse/reference against an authoritative Quran edition. Do not rely on a translation model or the localization generator to establish authenticity. |
| Existing hadith/dua/wisdom/library source assets, collection labels and references | Preserve source wording and attribution. Some existing source material is English-only and is intentionally retained. Supply a verified Arabic content edition through the content system rather than treating a sacred text as an interface string. |
| Qada estimation wizard: `dashboardQadha*`, `qadha*` | Review sensitive wording, puberty/age assumptions, estimation explanations and any statements about religious reward. The UI should explain an estimate without appearing to issue a ruling. |
| Kahf Mode / Focus / legacy Muraqaba and Zen names | Product terminology review to confirm the feature names. Legacy storage names remain unchanged; new Arabic UI uses وضع الكهف and وضع التركيز. |
| Prayer calculation methods/schools and location permissions: `calcMethod*`, `salah*`, `location*` | Native Arabic review of institution/transliteration names, madhhab terms, high-latitude handling and permission explanations. Test actual clipped/expanded text on compact screens. |
| Arabic plurals, counts, durations and relative dates | Review representative 0, 1, 2, 3, 10, 11, 99, 100 and 102 values. Valid ICU syntax is not proof of correct grammatical case in the surrounding sentence. |
| Donation/subscription/trial/payment/refund copy | Confirm Arabic is faithful to the actual commercial terms, currency and live payment behavior. No payment conditions should be inferred from a translated label. |
| Privacy policy, usage/notification permissions and native service explanations | Legal/product review of factual claims about third-party APIs, local storage, online content and Android access. Translation preserves existing claims; it does not independently verify them. |
| Native alarm/blocked/filter resources: `salah_*`, `prayer_message_*`, `blocked_motivation_*`, `filter_*` | Native editorial review of devotional prose, button clarity, TalkBack pronunciation and mixed Arabic/English app labels. These reminders are editorial UI copy, not quoted scripture. |
| Arabic typography and numeral conventions | Visually review IBM Plex Sans Arabic weights, diacritics, line height and font scaling. Compact timers and IDs may retain Western numerals; localized Arabic-Indic display must never alter persisted values or references. |

Record reviewer, date, key/screen, accepted wording and any verified source when resolving an item. Add new keys to the appropriate review category as features are added.
