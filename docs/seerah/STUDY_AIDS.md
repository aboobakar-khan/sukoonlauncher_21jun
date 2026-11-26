# Seerah study-aid preparation

Study aids are generated during development and stored separately from the book.
The Android app does not contain a provider, API key, prompt, AI dependency or
generation code. No provider configuration is needed to read an installed aid.

`tool/seerah/generate_study_aids.py` uses Python's standard library. Its defaults
use prepared source content under `build/seerah_prepared`, original legacy aid
material under `tool/seerah/legacy`, and development evidence/checkpoints under
`build/seerah_generation`. These paths are outside the production asset bundle.
The retained authored aids are in `content/seerah/study_aids`; their 193 short
evidence records are in `content/seerah/evidence`, also outside the asset bundle.
Use those retained paths for reproducible validation after a clean build. The
`build/` paths are disposable staging and generation checkpoints.

## Current authored material and review status

The development model authored new candidates against the prepared source topics.
Each candidate has a summary, 3–6 key learnings and exactly three questions. Each
question has a stable ID, four distinct options, a correct answer index, an
explanation and an original source-paragraph ID. Question order is stable, and
correct-answer positions are rotated reproducibly across topics.

The retained corpus contains 193 aids and 579 questions. All source hashes match
the prepared converter output; all 579 short evidence excerpts preserve actual
source wording, case and punctuation (whitespace differences alone are allowed).
The corpus check reports no duplicate summaries or repeated question text across
topics. These checks do not establish that only one option is historically
correct. Source comparison and qualified review are recommended for uncertain
historical or religious claims.

The original development authoring session stored generic model placeholders,
not a verifiable model identifier. Retained provenance therefore records
`provider: development-assistant` and `model: not-recorded`. This is candid about
the available record; it does not claim a specific model or external provider.

Every generated aid retains its **pending** review status and AI-generated
label. Validation proves schema,
identity, source-hash freshness, reference existence and an exact match for the
separately stored short evidence excerpt. It does **not** prove that a summary,
answer, interpretation, date or religious claim is accurate. Uncertain material
has review flags. Pending material must not be relabelled approved by a build.

The authored aid files can be retained under `content/seerah/study_aids` without
adding them to `pubspec.yaml`. Production publication is a separate step that
requires the book's redistribution and source-edition checks. Pending aids that
pass source, schema and evidence validation may be packaged with their honest
review flags and AI disclaimer. Approval of all 193 aids by a human is not a
default publication requirement. Qualified review remains recommended for the
flagged uncertainties. The generated disclaimer remains visible in the native
reader, and a build must not relabel pending aids as approved.

## Inspect and validate

```sh
python3 tool/seerah/generate_study_aids.py audit
python3 tool/seerah/generate_study_aids.py validate \
  --output content/seerah/study_aids \
  --evidence-directory content/seerah/evidence \
  --report docs/seerah/study-aid-validation.json
python3 -m unittest discover -s tool/seerah -p test_study_aids.py
```

The audit checks all existing English topics against the source topic IDs. It
reports structural defects and source-string screening without certifying
semantic correctness. The report does not copy book passages.

Use `--output content/seerah/study_aids` to validate retained candidates rather than
the staging output. Missing, stale or structurally invalid aids fail validation.
`--require-reviewed` is an optional stricter QA policy; when explicitly selected,
it also fails for pending or rejected aids. It is not a default requirement for
publishing valid AI-labelled study aids.
The validation report includes corpus-wide duplicate-summary, repeated-question
and unique-question-ID checks. Excerpts are capped at 32 words both when
importing candidates and validating retained evidence.

## Resume model-authored drafts without a network provider

A development model can produce numeric files such as `001.json` in a directory
outside the Flutter assets. Each input candidate must contain:

```json
{
  "topicId": "ch-1-t-1",
  "sourceHash": "the exact prepared topic contentHash",
  "summary": "An original, source-grounded concise summary.",
  "keyLearnings": ["First supported point.", "Second supported point.", "Third supported point."],
  "questions": [
    {
      "question": "A meaningful source-based question?",
      "options": ["Correct option", "Distinct alternative", "Another alternative", "Fourth alternative"],
      "correctIndex": 0,
      "explanation": "Why this answer follows from the cited paragraph.",
      "sourceParagraphId": "ch-1-t-1-p-1",
      "supportingQuote": "A short exact excerpt from that paragraph"
    }
  ],
  "reviewFlags": ["Any uncertainty requiring qualified review."]
}
```

The example shows one question to explain the fields; valid input requires three.
The pipeline generates stable question IDs itself. It removes `supportingQuote`
from reader assets and retains it only in the development evidence directory.

```sh
python3 tool/seerah/generate_study_aids.py generate \
  --candidates-dir /absolute/path/to/development-drafts \
  --model the-development-model-used
```

An unchanged, valid asset with matching source hash and prompt version is skipped
on subsequent runs. Changed source topics regenerate individually. `--only`
accepts public topic IDs, `--limit` bounds a batch, and `--dry-run` reports work
without invoking a provider or reading a credential. Atomic file replacement
protects checkpoints against interruption. `--force` explicitly replaces drafts.

## Optional configured development provider

The script also accepts an explicit HTTPS chat-completions endpoint and model:

```sh
python3 tool/seerah/generate_study_aids.py generate \
  --endpoint https://your-provider.example/exact-chat-completions-path \
  --model your-configured-model --key-env SEERAH_AI_API_KEY
```

Set the credential only in the named environment variable. The endpoint and
model can instead come from `SEERAH_AI_ENDPOINT` and `SEERAH_AI_MODEL`. A key by
itself does not identify an endpoint or model; the tool will not guess a provider
or repurpose application authentication. Credentials, requests and provider
responses are not printed in failures.

For an installed development tool, `--command-json '["program","argument"]'`
executes a command directly without a shell. It receives a JSON object containing
`system` and `user` strings on stdin and returns the candidate JSON on stdout.
The same source checks, pending review and resumability rules apply.

## Optional qualified review and source updates

When reviewing an aid, compare the complete corresponding source topic, summary
and every question. Check
historical context, dates, names, theological wording, distractor ambiguity and
whether the cited paragraph actually supports the explanation. An exact excerpt
alone is insufficient. Record approval only after that review:

```json
{
  "status": "approved",
  "flags": [],
  "reviewer": "The actual reviewer",
  "reviewedAt": "An actual ISO date",
  "notes": "What was checked and any corrections made"
}
```

If flags were raised, preserve them and add `resolvedFlags` documenting their
resolution. Rejected or stale aids cannot pass reviewed validation. A source hash
must never be updated merely to silence validation. For a formatting-only source
change, compare every paragraph ID and every paragraph's exact text first and
retain a migration proof; substantive changes require review or regeneration.
`docs/seerah/study-aid-hash-migrations.json` records the single such migration for
topic 120: the converter repaired explicit list numbering without changing any
source paragraph ID or text. No summary, question or answer was regenerated for
that formatting correction.
