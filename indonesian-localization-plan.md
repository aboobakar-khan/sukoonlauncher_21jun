# Indonesian localization implementation

Recorded on 2026-11-25. The measured deliverable status is maintained in
`docs/localization/indonesian-coverage-report.md` and
`docs/localization/indonesian-coverage.json`.

Preserve the existing English/Arabic resources, Riverpod locale state, offline
ARB generation, native Android language bridge, religious datasets and pricing.

1. **Implemented — research and terminology.** Official Indonesian/Android/
   Flutter/CLDR references and unavailable sources are recorded in the glossary
   and review documents. Independent automated linguistic/content reviews were
   applied. Native-speaker and qualified religious approval remain outstanding.
2. **Implemented — resources.** All 2,050 original source messages plus 23
   required additions have Indonesian entries: 2,073 keys in each catalogue.
   The 73 deliberate equal terms and six labeled English religious-source
   fallbacks are documented. Every original English/Arabic entry and metadata
   value is preserved against the pre-Indonesian snapshot.
3. **Implemented — locale integration.** Canonical `id`, regional/legacy aliases,
   instant switching, persisted selection, background resolution, Android
   per-app integration, 67 native strings and three plurals are present.
   Existing channel IDs/settings and Arabic RTL behavior are preserved.
4. **Implemented — regional presentation and source boundaries.** Locale-aware
   numbers, percentages, Hijri labels, word clock and system/saved 12/24-hour
   behavior are covered in source/tests. Religious search aliases preserve the
   app alphabet and Arabic search. Existing sacred text/citations are retained
   with source-language notices where appropriate; no unlicensed Indonesian
   sacred dataset was bundled. Currency, location and prayer calculations are
   independent of language.
5. **Static checks passed; runtime continuation partially blocked.** Translation
   contracts, 10 checker tests, six native tests, resource generation, literal
   audit and Dart error analysis completed. Isolated generation/direct formatting
   reproduced all five output files; the root generator command itself exited
   with a child formatter telemetry permission error. Whole-root analysis using
   a supported writable cache reported zero errors, 23 warnings and 37 infos
   (four TODO notes). The first full Flutter run was
   interrupted at 60 passed/two failed; fixtures were fixed without a passing
   rerun. The capture retry produced two settings PNGs, then hung during cleanup.
   Further elevated checks were stopped by the approval service's
   `session_turn_limit_exceeded` limit; controls were not bypassed. Android
   compilation/unsigned release QA packaging passed for an earlier snapshot,
   before a subsequent source-notice fix; the final tree needs a rebuild. Signed
   release packaging also requires the absent release keystore. Consult the
   coverage report for exact final outcomes.
6. **Reports and store draft prepared.** Reproducible measured coverage,
   glossary/review materials, language-addition guide and unpublished Indonesian
   Play copy are supplied. Android device/emulator validation, process/reboot/
   background checks, recognized local prayer-schedule comparisons and human
   sign-off remain release checks. A widget screenshot is not an Android
   system screenshot or proof of native/background behavior.

Final runtime status is incomplete: two settings PNGs were individually reviewed
with no observed clipping, but the 40-capture matrix and full Flutter suite did
not pass. Seven dedicated time-format tests, three Wisdom notice tests and final
capture-harness stabilization are statically clean but await execution. The
final Wisdom source-notice fix preserves the original English asset text.

No store publication or GitHub push is part of this implementation request.
