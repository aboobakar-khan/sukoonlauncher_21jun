# Independent Indonesian resource review

## Review scope

A second AI reviewer independently read all **1,025 first-half messages** against
the English source after the first writer completed the fragment. The same
reviewer composed the second half and then checked consistency across batches.
This is not native-speaker verification and is not Islamic scholarly approval.
The app still requires a qualified Indonesian-speaking Muslim reviewer for the
religious and contextual issues in `indonesian-content-review.md` and the glossary.

## Corrections made

**49 first-half values** were revised after independent review:

- The language selector now uses the requested **Ikuti bahasa sistem**. Generic
  `Default` labels become **Bawaan**, **Bawaan sistem**, or contextual **peluncur
  bawaan**; a device-default language choice remains distinct from a default font.
- **Luring** is consistent with the second half for offline content. Android
  loanwords such as **wallpaper**, **font**, **timer**, **file**, and **cache**
  remain recognizable technical interface terms; they are not accidental English
  sentence fallbacks.
- `rating` becomes **nilai** in rating actions. The unnecessary English `geek`
  phrase is replaced with **Tampilkan waktu dalam biner**.
- `hubPermUsageDesc` uses **aplikasi yang diblokir**, not **aplikasi terlarang**.
  User-selected app blocking must not imply that those apps are religiously
  forbidden.
- Prayer notifications address **Allah** instead of the stiff **Tuhan Anda**.
  No religious ruling, citation or claim was added by that language correction.
- Schedule-loading and schedule-feature labels use **jadwal salat**. References
  to the instant an alarm fires retain **waktu salat** where that is the intended
  meaning. The terminology was reviewed in context, not globally substituted.
- The onboarding dhikr feature uses **tasbih digital**; progress copy is more
  concise; completed salat uses **ditunaikan**.
- **Jangan ganggu** follows sentence-case terminology consistently.
- Literal motivational phrases ("You are enough", "Stay grounded") and gentle-
  reminder copy now read naturally as **Diri Anda berharga**, **Jaga ketenangan**,
  and **Pengingat ringan**, with the original calm intent preserved.

The second-half consistency pass changes **hari berturut-turut** to the more
compact **hari beruntun**, uses **Atur ulang** rather than `Reset`, and aligns
file-access messages to **file**, matching the first half and familiar Android
terminology. This does not change stored metrics, reset behavior or file handling.

The prayer abbreviation **ASR** remains an understandable compact label for
Asar. It is a source label, not untranslated prose. Its display width is unchanged.

## Deliberate source-language content

The first-half Qur'anic excerpts in `sessionTimerQuranQuote` and
`sessionTimerExtendedWarning` remain in their original English after a visible
**Terjemahan sumber (Inggris):** notice. Quotations and references are preserved
exactly. Other named fallbacks are enumerated in `indonesian-content-review.md`.
No Indonesian sacred dataset was fabricated or attributed to Kemenag.

Proper names, hadith collection names, institution names, acronyms and genuine
Indonesian loanwords may match English source text. Language names remain
**English**, **العربية**, and **Bahasa Indonesia**.

## Structural review results

- First-half exact parity: **1,025/1,025** source keys; all strings nonempty.
- Second-half exact parity: **1,025/1,025** source keys; all strings nonempty.
- `IcuMessage` parser comparisons pass for argument names, types and every
  plural/select branch set in both fragments after review.
- First-half Arabic-script runs and currency markers match the English source.
- Sacred quotation payloads and references are unchanged under their notices.
- No prices, payment currencies, prayer calculations, stored religious content,
  dates or user preferences were modified by the review.

These are measured resource checks. Screenshot, device, release-build and
regression results are reported by the main implementation and must not be
inferred from this linguistic document.

## Google Play editorial draft

`id-play-store.md` contains separate, unpublished Indonesian materials. Counts:

| Field | Characters | Limit |
| --- | ---: | ---: |
| Title | 28 | 30 |
| Short description | 74 | 80 |
| Full description | 2,362 | 4,000 |

The file also includes ten screenshot-caption drafts, release notes, onboarding
copy and FAQs. It preserves **Sukoon Launcher**, describes all features as free,
and describes UPI/Ko-fi donations as voluntary without creating subscription or
religious-outcome claims. The screenshot captions are editorial copy, not proof
that screenshots were captured. Store publication was not performed.

## Independent engineering follow-up

A read-only review checked the locale notifier, saved-localization loader,
canonical tag helper, formatting helper, search normalization, native locale
bridge and source-language notices. Existing user-selected locale persistence is
serialized; `id-ID`, `id_ID`, and Android's historical `in` map to `id`; the
unsupported Indonesian Hijri-package locale is avoided while Indonesian month
names are rendered separately. These are code-review observations, not device
or process-death test results.

The review found prayer-settings rows and next-prayer summaries still forcing
12-hour output. Those display paths now read the existing time-format preference
and pass it to the legacy helper; standalone rows can use the system convention.
The fasting confirmation uses the same preference. API time parsing, scheduling,
prayer calculations and persisted time values are unchanged. The 24-hour helper
uses the locale's `DateFormat.Hm` pattern (Indonesian `HH.mm`). Direct Dart
formatting parsed both touched files successfully; its final telemetry write was
blocked by filesystem permissions, which is separate from source parsing.

The main implementation was also alerted to verify Qur'an response-language
metadata rather than labeling content with only the requested language, and to
review relabeling of legacy Flutter-created prayer notification channels when
switching languages. Consult the final implementation/coverage report for the
resolution of those findings. No additional Flutter test process was started by
this reviewer while the main test run was active.
