# Dashboard and legacy reader localization audit

## Completed

- Finished interface labels/dialogs in Deen Mode, Dhikr Analytics and Adhkar tabs, the Qadha estimation wizard and tracker, saved verses, widget customization, charity records, fasting, notes, offline downloads, review prompts, premium status, Ramadan history, subtle reminders, and weekly share reports.
- Added `dashboard_labels.dart` as a mapping from historical domain labels to generated ARB accessors. Historical category, enum and persistence identifiers remain unchanged, and custom user text is returned verbatim.
- Added Arabic ICU plural forms for saved verses, extra charity entries, relative times, nights remaining and streaks. Counts, durations, month/date labels and structured share text use localization resources or `intl`.
- Qadha inputs and charity amounts accept Western, Arabic-Indic and Eastern Arabic-Indic digits. Stored numbers stay numeric and locale independent.
- Replaced directional text alignment/margins/padding with directional equivalents in the affected screens. Horizontal lists/pages use ambient direction; vertical drawer and bottom-swipe gestures remain vertical.
- Removed letter spacing from Arabic UI styles. Dedicated existing Arabic/Quran font choices and sacred source strings remain intact.
- Added dashboard localization tests for source identifier preservation, Arabic plural forms, instant locale/direction switching and Hadith filtering after translated labels.

## Content-language boundaries and human review

The bundled Arabic Quran, Hadith, Dua and Dhikr source text was preserved. English corpus translations, transliterations and citation/narrator names remain stored unchanged. Where the same original Arabic is already displayed, the duplicate English gloss is hidden in Arabic interface mode. Arabic corpus content was never generated from English interface strings.

The brief Deen Mode exit dialog retains its original English Hadith quotation; it needs a verified source Arabic version before replacement. The middle-session Quran quotation reuses the existing Arabic Quran quotation resource in Arabic mode and preserves the original English quotation in English mode. Deen Mode's existing “spiritual score” and Qadha estimation explanations are interface labels, not religious rulings or verified calculations; native Arabic editorial review should check their tone and the distinction between tracking estimates and religious obligations.

Charity category `Hadith Gift` is an existing persisted identifier. The Arabic interface displays “هدية”; confirm the intended source English category wording with the product owner. Existing charity amounts in different currencies remain grouped exactly as before; this task does not alter financial behavior.

Existing source references and authored educational content were not religiously authenticated in this localization task. A qualified reviewer should verify the pre-existing Dua/Hadith snippets, completeness, attributions and Qadha estimation guidance before publication.

## QA scope

Scoped Dart analysis completed with zero errors/warnings; global generation/tests/build and device screenshots are recorded in the parent coverage report. The legacy paywall is already an immediate redirect to Donation; no UI copy remains in that file. `interactive_app_drawer.dart` and `swipe_back_wrapper.dart` contain no user-facing strings and use vertical gestures, so no wording/gesture change was needed there.
