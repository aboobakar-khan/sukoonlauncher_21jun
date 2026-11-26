# Seerah source and conversion audit

The authoritative development input is
`~/Desktop/Sealed_Nectar_Extraction/Final_Book/Original/Sealed_Nectar.sqlite`.
The raw APK asset `raw/base/assets/arm` is byte-identical. Both have SHA-256
`20a6244bbbdce36595554ada40ea14a3e872fa7c3d9abb62e0481b065a18869d`.
SQLite's integrity check returns `ok`.

## Programmatic counts

| Measure | Count |
| --- | ---: |
| Chapter rows | 48 |
| Topic rows | 193 |
| Topic-heading rows | 193 |
| Native semantic blocks | 2,418 |
| Paragraph blocks | 1,578 |
| List-item blocks | 256 |
| Quotation blocks | 205 |
| Heading blocks inside source topics | 194 |
| Explicit `ayat` quotation blocks | 185 |
| Raw source-content characters | 1,025,841 |
| Raw whitespace-delimited source tokens, including markup | 171,119 |
| Rendered whitespace-delimited words | 168,073 |
| Rendered normalized characters | 962,451 |
| Empty presentation blocks removed | 3,331 |

The rendered word count is the sum of `len(rendered_topic_text.split())` after
HTML/entity and escaped-quote decoding. It excludes manifest titles and counts
all words in the original content, including quotations and reference text.
Raw markup tokens are reported separately. The extraction's own report labels
its 168,072 total approximate; it is not used as the converter's word-count
oracle. A heading row and a heading block are different source structures.

All declared per-chapter topic counts match their source rows. Topic-heading
IDs and chapter ownership match the topic rows in the same order. Names match
for 192 of 193 rows: heading row 25 truncates the longer name in topic row 25.
The report preserves both original strings and marks the combined metadata
comparison false. Reader topic titles use the complete `topic.name` value.
`Complete_Book.json`, all 48 chapter JSON files, the table of contents and all
193 topic bodies in `Complete_Book.html` match the database. The converter uses
the database directly rather than trusting the derived exports.

## Existing-content comparison

The prior English catalog has 15 chapters and 63 topics. All 63 topic bodies
differ from the source after case-sensitive whitespace normalization; none is
treated as an already-complete copy. The machine-readable report records token
coverage, edit counts, individual source-block coverage, bracketed annotations
and available semantic formatting for every existing topic. It distinguishes
source text from prior wording rather than reconstructing missing prose.

Every existing public chapter/topic ID is retained. Source topic IDs are stored
separately from chapter-local topic IDs. Source paragraph IDs are deterministic
within a given content version. Reading progress can therefore continue using
the existing chapter/topic identities.

## Source defects retained and reported

- Topics 71 and 72 contain identical complete text in the database. Both remain
  in source order; the converter does not decide which authored topic to delete.
- Chapter 21's title ends with `Battle of the` in the database. It remains exact.
- Topic-heading row 25 omits the final word of the corresponding topic title.
  The manifest uses the complete topic-row title; both source values are recorded
  in `sourceIssues.headingMetadataDifferences` without changing the database.
- Topic 174 ends midway through its last word. It is flagged for comparison with
  an authorized complete edition. Topic 39 also ends in an alphanumeric character;
  this weaker punctuation-based candidate is reported for review, not classified
  automatically as missing prose.
- Topic 7 contains the malformed HTML tag `dir.<p`. Its visible text is preserved
  and the unsupported tag is reported.
- Topic 126 references `images/seal.png`, which is absent from the extraction's
  asset directory. The missing illustration is reported; no substitute is invented.
- Backslash/ampersand artifacts are preserved and counted by topic.
- The source has 59 uses of unmapped CSS classes across 29 topics. The original
  stylesheet is absent. Their visible text is preserved and each class is reported
  for review rather than guessing semantic formatting from names such as `style1`.

Explicit source HTML list starts, alphabetic markers and per-item `value`
resets are retained. A repair to the converter honors topic 120's explicit
numbering reset. Only its list metadata changes; its paragraph IDs and every
paragraph's exact text are unchanged. The related study-aid hash migration must
retain that equality proof. A list heading or quotation consumes its marker once,
so following blocks of the same item are continuations.

## Conversion and packaging boundaries

`prepare_content.py` uses only the Python standard library. It runs at development
time and emits compact metadata, per-topic semantic JSON and an inverted search
index. The app does not need SQLite, original HTML, HTML parsing or source files
to read a prepared topic. Text preservation is checked using both an independent
HTML parser and a tag-stripping character comparison. Unsupported source content
is retained or explicitly reported.

The largest topic payload is about 48 KB; a chapter-level payload would reach
about 170 KB. Topic files keep each reader decode bounded to the selected topic.
Desktop JSON timings in the JSON audit are diagnostics, not Android performance
claims. Device measurements are documented separately.

No exact edition identifier or redistribution grant is present in the supplied
extraction. The complete source-derived book is integrated into the current
project's existing reader assets for the requested local launcher update, with
the explicit manifest marker `private-local-unverified-rights`. This does not
assert public redistribution permission. Public publication requires a verified
rights record bound to the source hash and an explicit review of the source
defects. Credit text and a privacy-policy entry are recorded separately from
source verification. No missing original passage has been generated by AI.

## Reproduce

```sh
python3 tool/seerah/prepare_content.py
python3 tool/seerah/package_content.py local
python3 -m unittest discover -s tool/seerah -p 'test_*.py'
```

The converter's default output is `build/seerah_prepared`, outside Flutter's app
asset declarations. The detailed report is `docs/seerah/content-audit.json`.
`package_content.py local` explicitly installs the validated complete catalog into
the current app assets without changing its native package identity. Its public
`publish` mode still requires `--rights-file`; local mode never labels rights
verified. Asset contracts accept the current private-local 48-chapter catalog or
a rights-verified catalog, with current hashes and valid source-linked study aids.
Pending review status, flags and AI disclaimers remain explicit; strict
human-review validation is available as an optional publication check.
