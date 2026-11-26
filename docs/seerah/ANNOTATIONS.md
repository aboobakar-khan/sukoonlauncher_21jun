# Offline reader annotations and introduction

The existing Seerah reader offers a native long-press menu with Highlighter,
Copy and Add note. Highlighter opens yellow, green, blue, pink and orange choices.
A note adds a clickable forest-green dotted underline to its exact source range.
Tap it to view, edit or delete the personal note. Removing a note retains its
highlight; removing a highlight retains its note.

Highlights & Notes is available from the book home and the reader toolbar. A
saved passage returns to its exact source line, including a line deep inside a
paragraph taller than the screen. The collection also allows editing notes,
removing highlights, or deleting the complete annotation.

## Storage and rendering

- Existing SharedPreferences stores versioned JSON at
  `seerah_reader_annotations_v1`; no database or dependency was added.
- Source language, topic and paragraph IDs, UTF-16 offsets, exact quote and source
  hash anchor each annotation. Grapheme boundaries protect combining characters,
  Arabic marks and emoji. A moved quote relocates only if unique; ambiguous or
  missing passages receive no misleading styling.
- Writes are serialized and awaited before success. Failed writes retain the
  prior saved state; failed note saves retain the draft. Unreadable storage is
  preserved and must successfully reload before any write is allowed.
- Native SelectionArea, SelectionListener, RichText and TextSpan preserve source
  prose and semantic bold/italic formatting. Only actively selected paragraphs
  stay alive while selection handles cross the viewport. Unselected blocks use
  the existing lazy native sliver and 200-pixel cache.
- Explicit annotation navigation walks the native list only until its target is
  mounted, then resolves the selected line with native paragraph geometry. It
  does not pre-render the book, change ordinary saved-offset geometry, or add
  background work.
- Annotation storage initializes only when a reader/collection subscribes and
  disposes after the last subscriber and accepted save finish. No Seerah state
  was added to launcher startup. There are no app network requests or AI calls
  in these features.

## Introduction content awaiting the user's permission integration

The Introduction is separate from all 48 original chapters and their progress
IDs. `assets/seerah/introduction.json` currently contains three empty sections:
importance of studying Seerah, the book and author, and the original author's
preface. The user will integrate permission later. No religious introduction
prose, rewritten passage, invented attribution or permission has been added.

When licensed published text is supplied, preserve it verbatim in the appropriate
section's `paragraphs`. Record its title, author, publisher, edition, locator,
source URL, `verbatim-published` provenance, and explicit false AI provenance
flags. Record the actual rights holder, license, evidence URL, verifier, date and
scope granting offline app redistribution. Bind the grant to the exact source
text digest. The SHA-256 is computed from UTF-8 paragraphs joined with exactly
two LF characters. Set a section available only when those facts are verified;
metadata fields alone do not prove external permission.

The independent introduction provider reads this compact asset only when opened.
The UI shows attribution for available passages. The Dart loader and Python asset
contract reject missing permission, mismatched identity and generated/rewritten
provenance. No runtime hashing package or remote permission lookup is needed.

## Verification

Focused Flutter tests cover persistence and restart-style repository recreation,
failed saves/loads, overlapping marks, independent deletion, all five colors in
both themes, Unicode, exact native copying, multi-paragraph selection, note-link
taps, large text and deep passage navigation with bounded lazy rendering.

The isolated on-device profile target also exercises annotation creation,
platform-storage reload, collection jumps, native note taps, editing/deletion,
startup laziness, disposal and actual FrameTiming scroll measurements. See
`device-annotations/` for the current physical-device results when that run has
completed. The final production launcher must still be built from `lib/main.dart`
and installed as `com.sukoon.launcher`, rather than the QA integration target.
