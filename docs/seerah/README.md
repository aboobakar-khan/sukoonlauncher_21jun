# Seerah implementation and reproduction

The reader remains in **Islamic Dashboard → Sealed Nectar**. This work extends
that existing Flutter feature. The current project's assets now contain the
complete book for a local update of the existing launcher. Optional isolated QA
builds below are only a testing workflow.

## Current content status

The supplied SQLite source contains **48 chapters, 193 topics, 193 topic-heading
rows and 168,073 rendered words**. Words are counted by whitespace after source
HTML/entity decoding, excluding manifest titles. All 63 existing English topic
bodies were audited against this source, including chapters 1–15.

There are **193 retained development study aids and 579 questions** under
`content/seerah/study_aids`. They are source-linked candidates, not automatically
approved historical or religious material. Supporting excerpts remain separately
under `content/seerah/evidence`; evidence and generation tools are not app assets.

The current app asset bundle contains **48 English chapters / 193 topics and
193 study aids**, while retaining the existing **5 Hinglish chapters / 14 topics**.
Its English manifest is explicitly marked `private-local-unverified-rights`.
This local integration does not claim permission for public Play Store
redistribution. Public publication awaits verified edition/redistribution
evidence and source-defect review. Generated aids retain their actual pending
status, flags and AI disclaimer; human approval is an optional stricter release
check. A credit or privacy-policy entry does not supply rights evidence.

See [SOURCE_AUDIT.md](SOURCE_AUDIT.md) for exact counts and fidelity checks, and
[STUDY_AIDS.md](STUDY_AIDS.md) for generation, evidence and review details. Reported
source issues include duplicate topics 71/72, a truncated chapter 21 title, a
shorter heading-row 25 title, topic 174's incomplete ending, the absent seal
illustration, malformed HTML and unmapped presentation classes. Original wording
is preserved; no missing book passage is reconstructed.

## Runtime architecture

- Seerah repositories and the metadata manifest initialize only when a reader
  route subscribes. The launcher does not load Seerah prose, search or study aids.
- Opening a topic reads one compact semantic JSON asset. Native selectable rich
  text and `SliverList.builder` lay out visible blocks with a 200-pixel scroll
  cache. There is no Seerah WebView, runtime HTML parser, AI call or database.
- The repository retains at most three recently read topics and coalesces
  duplicate in-flight reads. Search loads its compact inverted index on the first
  body-text query; study aids load only when expanded. No next-topic prefetch runs.
- Riverpod disposes the repository, topic cache and index after the last reader
  route closes. Font/spacing preferences deliberately retain their small settings
  state; they do not retain book content.
- Existing chapter/topic identities remain compatible with saved progress and
  bookmarks. SharedPreferences stores progress and quizzes. Scroll offsets save
  after a 750 ms debounce and flush on lifecycle changes/disposal, rather than on
  each frame. Quiz state is checked against its source identity/hash.

## Prepare and validate

Run from the project root with the supplied extraction installed at
`~/Desktop/Sealed_Nectar_Extraction`:

```sh
python3 tool/seerah/prepare_content.py
python3 tool/seerah/generate_study_aids.py validate \
  --output content/seerah/study_aids \
  --evidence-directory content/seerah/evidence \
  --report docs/seerah/study-aid-validation.json
python3 -m unittest discover -s tool/seerah -p 'test_*.py'
```

Preparation uses the original SQLite file and stages compact JSON in
`build/seerah_prepared`; the explicit local packaging step below integrates it
into the existing app's assets.
`docs/seerah/content-audit.json` records source/export comparisons and defects.
Source or formatting changes must pass the exact paragraph/text checks before
related aid hashes can be migrated; substantive changes require renewed review.

## Update the existing local launcher

```sh
python3 tool/seerah/package_content.py local
flutter pub get --offline
flutter build apk --release --target lib/main.dart --target-platform android-arm64
```

Run these from the original project root using its existing signing
configuration. `local` validates all content, aids, evidence and the search index,
copies the complete English catalog into `assets/seerah`, and registers all 48
chapter directories. It does not change the Android application ID, add a QA
suffix, fabricate verified rights or publish anything to Play. Update the existing
installed package with matching signing credentials; retain its app data.

### Confirmed main-launcher installation

On November 26, 2026 at 23:26 IST, the main `lib/main.dart` release build was
installed on the connected SM-S721B as `com.sukoon.launcher`. This was a fresh
installation after the user uninstalled the previously signed app. The installed
APK hash matches the built artifact. Its 48 populated English chapters, 193 topic
bodies, 193 study aids and search index were compared byte-for-byte with the
current source-project assets. The physical phone displayed populated chapters
beyond the old chapter-15 limit and the reader's `Section 60 of 193` footer.

All 48 Python content tests and 36 focused Flutter reader tests passed; targeted
Flutter analysis found no issues. See
[`device-main-full/installation.json`](device-main-full/installation.json) for
artifact identity and device verification. Earlier `build-sizes.json` and QA
reports describe their historical builds, not this new main-launcher artifact.

## Optional isolated device preview

```sh
python3 tool/seerah/package_content.py preview --output build/seerah_preview
cd build/seerah_preview
flutter pub get --offline
ORG_GRADLE_PROJECT_sukoonQa=true \
SEERAH_REPORT_DIR=/Users/aboobakar/abubakar/sukoon24nov/docs/seerah/device-full-preview \
flutter drive --profile \
  --driver=test_driver/seerah_performance_driver.dart \
  --target=integration_test/seerah_performance_test.dart \
  -d RZCY324E9HF
```

Replace the serial with the intended connected device. The preview copy forces
`sukoonQa=true` in its Gradle properties, giving it package
`com.sukoon.launcher.l10nqa`; the integration test also checks this identity. The
packager copies only validated reader assets, registers all 48 chapter asset
directories and leaves the source project's local app assets unchanged.

**Do not add `--no-pub` to the first profile `flutter drive` invocation.** After
a normal `pub get`, Flutter must regenerate the integration-test native plugin
for that build. Skipping this step can leave the native integration plugin absent
and produce `MissingPluginException` during screenshot capture.

The absolute report path keeps screenshots and `profile.json` in the source
project's documentation rather than inside the temporary preview tree. The reader
test exercises the book, study panels, long passages and repeated navigation.
Launcher startup measurements must instead use the explicit `lib/main.dart`
target; an integration target that navigates Seerah is not a launcher baseline.
See [PERFORMANCE.md](PERFORMANCE.md) for device results, artifact provenance and
measurement limitations.

## Rights-gated publication and optional review checks

Use an actual verified rights record, not a fabricated approval or placeholder.
It must identify `edition`, `rightsHolder`, `redistributionScope`, `evidence`,
`verifiedBy` and `verifiedOn`, explicitly set `redistributionPermitted` to true,
and bind `sourceSha256` to this exact database:

```text
20a6244bbbdce36595554ada40ea14a3e872fa7c3d9abb62e0481b065a18869d
```

The record must also set `sourceIssuesReviewed` to true and supply substantive
`sourceReviewNotes` addressing the documented defects. Those fields record work
actually completed; the tooling cannot verify a claimed permission or human
review merely because JSON fields are present.

After rights and source review are verified, publish from the original project
root, not the preview directory:

```sh
python3 tool/seerah/package_content.py publish \
  --rights-file /absolute/path/to/verified-rights.json
```

Publication checks rights, source/asset identity, all 193 valid aids, 579 evidence
links and the search index before changing production assets. It preserves each
aid's actual review status, flags and disclaimer; a pending aid is not silently
relabelled approved. Structural/evidence validation does not prove historical or
religious accuracy.

For optional stricter QA, add `--require-reviewed` to the publication command or
run the validator below. These checks are expected to fail while candidates
remain pending. Passing them requires a genuine `review.status` of `approved`,
actual `reviewer`, `reviewedAt` and `notes` values, and documented `resolvedFlags`
where required. Do not invent those approvals.

```sh
python3 tool/seerah/generate_study_aids.py validate \
  --output content/seerah/study_aids \
  --evidence-directory content/seerah/evidence \
  --require-reviewed
```

Verified publication updates the English catalog and asset registrations while
retaining the existing Hinglish catalog.
Raw SQLite, complete HTML/Markdown, evidence excerpts and duplicate source
representations remain outside the production bundle.
