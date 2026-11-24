# Arabic UI terminology

Use this glossary for interface labels and editorial prose. Source Quranic text, hadith text, references and existing religious material retain their authoritative source wording. Interface localization does not establish a religious ruling.

| English / legacy key | Preferred Arabic | Usage |
| --- | --- | --- |
| Sukoon | سكون | Product name. Preserve third-party application names as installed. |
| Language | اللغة | Settings language selector. |
| System default | لغة النظام / الإعداد الافتراضي للنظام | Follows the actual device language; unsupported languages fall back to English. |
| Home screen | الشاشة الرئيسية | Launcher home. |
| App drawer | قائمة التطبيقات | Installed application list. |
| Settings | الإعدادات | Application settings. |
| Permission | إذن | Plural: أذونات. Explain the purpose before requesting access. |
| Usage access | الوصول إلى بيانات الاستخدام | Android usage permission, not accessibility access. |
| Notification access | الوصول إلى الإشعارات | Android notification listener access. |
| Notification filtering | تصفية الإشعارات | Holding distracting notifications on-device. |
| Focus mode | وضع التركيز | General focus/app blocking. |
| Kahf Mode / legacy `zen` | وضع الكهف | Keep the legacy enum/storage keys; render the current feature label. |
| Muraqaba | المراقبة | Translate only when explicitly referring to this concept; the current lock/focus feature is named Kahf Mode. |
| App blocking | حظر التطبيقات | Existing legacy strings sometimes use حجب; prefer حظر in new labels. |
| App timer | مؤقّت التطبيقات | A time limit for an application. |
| Timer / countdown | المؤقّت / العد التنازلي | Keep elapsed/remaining duration distinct. |
| Prayer / Salah | الصلاة | Plural: الصلوات. |
| Prayer times | مواقيت الصلاة | Calculated times; do not present estimates as guaranteed accuracy. |
| Prayer tracking | متابعة الصلاة | Recording the user's prayer history. |
| Fajr | الفجر | Stable domain key remains `Fajr`. |
| Dhuhr | الظهر | Stable domain key remains `Dhuhr`. |
| Asr | العصر | Stable domain key remains `Asr`. |
| Maghrib | المغرب | Stable domain key remains `Maghrib`. |
| Isha | العشاء | Stable domain key remains `Isha`. |
| Sunrise | الشروق | Distinct from a compulsory prayer. |
| Adhan | الأذان | Use إيقاف الأذان for the stop-audio action. |
| Qada / Qadha | قضاء الصلوات | Short tab: القضاء. Missed prayers: الصلوات الفائتة. |
| Nafl / Nafil | النافلة / النوافل | صلاة النافلة (singular), صلوات النوافل (plural). |
| Tahajjud | التهجّد | Keep distinct from all-night worship generally. |
| Ishraq | الإشراق | Preserve the application's distinct tracking entry; do not silently merge history with Duha. |
| Chasht / Duha | الضحى | Full label: صلاة الضحى. Chasht is a regional name. |
| Awwabin | الأوّابين | Full label: صلاة الأوّابين. Review the application's after-Maghrib usage with a qualified religious reviewer; the term is also used for Duha. |
| Rak‘ah | ركعة | Dual: ركعتان/ركعتين by grammatical case; plural: ركعات. |
| Dhikr | الذكر | Plural where needed: الأذكار. Counter: عدّاد الذكر. |
| Tasbih | التسبيح | Keep the devotional formula itself intact. |
| Quran | القرآن الكريم | Surah: سورة; verse: آية; verses: آيات. |
| Tafsir / Tafseer | التفسير | Preserve edition/author names and attribution. |
| Hadith | الحديث | Plural: الأحاديث. Preserve collection and grading references. |
| Dua | الدعاء | Plural: الأدعية. Do not generate religious text to fill an empty translation. |
| Islamic Hub | المركز الإسلامي | UI navigation grouping. |
| Hijri calendar | التقويم الهجري | `HijriCalendar.setLocal` follows the effective locale. |
| Suhoor | السحور | Before fasting. |
| Iftar | الإفطار | Breaking the fast. |
| Fasting | الصيام | Distinct from tracking a fast's completion. |
| Charity | الصدقة | Plural where needed: الصدقات. |
| Subscription | الاشتراك | Renewal, cancellation and pricing must be explicit. |
| Free trial | الفترة التجريبية المجانية | Do not invent trial or renewal conditions. |
| Donate | تبرّع | Distinct from purchasing a subscription. |
| Offline | دون اتصال بالإنترنت | UI resources and fonts are bundled; this does not imply every remote content provider is offline. |

## Writing and typography

- Use natural Modern Standard Arabic and concise action verbs. Avoid transliterating an ordinary interface word when a familiar Arabic term exists.
- Prefer Arabic punctuation and sufficient line height. Never apply positive Latin-style tracking to connected Arabic text.
- Use ICU plural rules in ARB, with `other` and appropriate zero/one/two/few/many forms. Native Arabic plurals include all six categories.
- Keep persisted identifiers, package names, API values and existing domain keys unchanged. Map those identifiers to localized presentation at the boundary.
- Preserve Western numerals where they are part of a reference, identifier, payment amount or established compact clock design. Arabic-Indic digits are supported for localized presentation; do not store display-formatted numbers.
- Use bidirectional isolation for an English application name, reference or user query embedded in Arabic prose. Do not translate installed applications or user-authored names.
