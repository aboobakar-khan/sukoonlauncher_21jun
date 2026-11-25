# Seerah redesign — November 25, 2026

The active Seerah screens have been rebuilt as a quiet editorial reading
experience. Design work used the frontend-design and UI/UX Pro Max skills,
with separate design, provider-contract, implementation, and test reviews.

## Direction

- Paper and ink, with a restrained botanical accent and six reading palettes.
- A left-aligned masthead, one begin/resume action, flat chapter rows, and
  chapter/topic search. Unavailable chapters are secondary and cannot open an
  empty reader.
- Stable Back, Contents, and reading settings controls. Each section is a
  normal selectable scrolling document, with explicit next/previous actions.
- Summary, key points, and untimed quizzes live in optional study aids after
  the original text. Source-language and generated-content notices remain.
- One scrollable settings sheet provides a live preview, text size, appearance,
  line spacing, and English/Hinglish edition controls.
- Cormorant Garamond, Source Serif 4, and DM Sans are bundled with their SIL OFL
  licenses, using the SeerahDisplay, SeerahProse, and SeerahUI font families.

The old hidden overlay, vertical pull-to-next navigation, drop caps, ornamental
rules, framed chapter cards, timed quiz advancement, and no-op bookmark action
are removed. Unused legacy palette, standalone quiz, and coming-soon UI files
were deleted after checking references.

Content assets and stored preference keys are unchanged. Topic identity is used
for resume and edition switching because the English and Hinglish catalogs
have different coverage. Contents navigation does not mark skipped text read.

## Verification and continuation

- All 27 focused tests passed, including all nine redesign tests with the
  bundled production fonts and the existing library loading, localization,
  and religious-content notice tests.
- Final targeted analysis reported no issues for the complete Seerah feature
  and the redesign regression tests.
- An Android debug APK including the bundled production fonts built,
  installed, and launched on the USB-connected Samsung SM-S721B. Its font
  manifest was inspected to confirm all three native font families.
- The regression file has nine tests, including topic search, contents jumps,
  and narrow/large-text settings persistence without reloading the book.
- Phone screenshot inspection remains pending. A previous approval-service
  session limit interrupted that step; test and analyzer verification were
  completed in the subsequent GitHub publishing turn.

To repeat the automated checks:

```sh
dart format lib/features/islamic_library test/seerah_redesign_test.dart
flutter analyze --no-pub lib/features/islamic_library test/seerah_redesign_test.dart
flutter test --no-pub test/seerah_redesign_test.dart test/library_loading_test.dart test/library_localization_test.dart test/religious_content_notice_test.dart
```

Inspect the actual home, reader, contents, and settings on the connected
phone in light and dark modes. Check the 320px/large-text cases, quiz feedback,
search and exact-topic resume, and update the USB build if fixes are needed.
Publication follows the existing `sukoon24nov/main` snapshot lineage, excluding
the development branch's tracked `.env` file and its history.
