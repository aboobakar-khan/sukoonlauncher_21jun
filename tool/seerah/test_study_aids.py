"""Run with python3 -m unittest discover -s tool/seerah -p test_study_aids.py."""

import copy
import importlib.util
import json
from pathlib import Path
import sqlite3
import sys
import tempfile
import unittest


SPEC = importlib.util.spec_from_file_location("study_aids", Path(__file__).with_name("generate_study_aids.py"))
study = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(study)


def topic():
    return {"id": "ch-1-t-1", "sourceTopicId": 1, "title": "A fictional example",
            "contentHash": "abc", "paragraphs": [
                {"id": "p-1", "text": "The fictional village stood beside a river. Its market opened on Monday."},
                {"id": "p-2", "text": "The fictional library held three rooms. The doors were painted blue."}]}


def candidate():
    return {"summary": "The fictional village had a riverside market and a library.",
            "keyLearnings": ["The village was beside a river.", "The market opened on Monday.", "The library had three rooms."],
            "questions": [
                {"question": "Where was the village?", "options": ["By a river", "On an island", "In a desert", "By a glacier"],
                 "correctIndex": 0, "explanation": "The source places it beside a river.", "sourceParagraphId": "p-1",
                 "supportingQuote": "The fictional village stood beside a river"},
                {"question": "When did the market open?", "options": ["Sunday", "Monday", "Tuesday", "Friday"],
                 "correctIndex": 1, "explanation": "The market opened on Monday.", "sourceParagraphId": "p-1",
                 "supportingQuote": "Its market opened on Monday"},
                {"question": "How many rooms did the library have?", "options": ["One", "Two", "Three", "Four"],
                 "correctIndex": 2, "explanation": "It had three rooms.", "sourceParagraphId": "p-2",
                 "supportingQuote": "The fictional library held three rooms"}], "reviewFlags": []}


class StudyAidTests(unittest.TestCase):
    def test_valid_candidate_remains_pending_and_evidence_stays_separate(self):
        asset, evidence = study.make_asset(candidate(), topic(), "test-provider", "test-model")
        study.validate_asset(asset, topic())
        self.assertEqual("pending", asset["review"]["status"])
        self.assertEqual(3, len(evidence["evidence"]))
        self.assertNotIn("supportingQuote", asset["questions"][0])
        self.assertEqual([1, 2, 3], [x["correctIndex"] for x in asset["questions"]])
        self.assertEqual("By a river", asset["questions"][0]["options"][1])

    def test_four_distinct_options_are_required(self):
        raw = candidate()
        raw["questions"][0]["options"][1] = "BY A RIVER!"
        with self.assertRaisesRegex(study.ValidationError, "distinct"):
            study.validate_candidate(raw, topic())

    def test_boolean_answer_index_is_not_an_integer_answer(self):
        raw = candidate()
        raw["questions"][0]["correctIndex"] = True
        with self.assertRaisesRegex(study.ValidationError, "integer"):
            study.validate_candidate(raw, topic())

    def test_reference_must_exist_in_exact_topic(self):
        raw = candidate()
        raw["questions"][0]["sourceParagraphId"] = "other-topic-p-1"
        with self.assertRaisesRegex(study.ValidationError, "Unknown source"):
            study.validate_candidate(raw, topic())

    def test_quote_must_match_its_cited_paragraph(self):
        raw = candidate()
        raw["questions"][0]["supportingQuote"] = "An invented detail about an ocean."
        with self.assertRaisesRegex(study.ValidationError, "absent"):
            study.validate_candidate(raw, topic())

    def test_exact_evidence_does_not_hide_case_or_punctuation_edits(self):
        for quote in ("the fictional village stood beside a river", "The fictional-village stood beside a river"):
            raw = candidate()
            raw["questions"][0]["supportingQuote"] = quote
            with self.subTest(quote=quote), self.assertRaisesRegex(study.ValidationError, "exact wording"):
                study.validate_candidate(raw, topic())

    def test_evidence_allows_whitespace_only_variation(self):
        raw = candidate()
        raw["questions"][0]["supportingQuote"] = "The fictional village\nstood beside a river"
        study.validate_candidate(raw, topic())

    def test_stale_hash_cannot_resume(self):
        asset, _ = study.make_asset(candidate(), topic(), "test", "test")
        asset["sourceHash"] = "old"
        with self.assertRaisesRegex(study.ValidationError, "stale"):
            study.validate_asset(asset, topic())

    def test_separate_evidence_detects_tampering(self):
        asset, evidence = study.make_asset(candidate(), topic(), "test", "test")
        study.validate_evidence(asset, topic(), evidence)
        evidence["evidence"][0]["supportingQuote"] = "This quotation was invented."
        with self.assertRaisesRegex(study.ValidationError, "absent"):
            study.validate_evidence(asset, topic(), evidence)

    def test_saved_evidence_has_the_same_excerpt_length_limit(self):
        source = topic()
        source["paragraphs"][0]["text"] = "word " * 40
        asset, evidence = study.make_asset(candidate(), topic(), "test", "test")
        evidence["evidence"][0]["supportingQuote"] = "word " * 33
        with self.assertRaisesRegex(study.ValidationError, "32 words"):
            study.validate_evidence(asset, source, evidence)

    def test_malformed_nested_metadata_is_a_validation_error(self):
        for key in ("review", "provenance"):
            asset, _ = study.make_asset(candidate(), topic(), "test", "test")
            asset[key] = []
            with self.subTest(key=key), self.assertRaisesRegex(study.ValidationError, "object"):
                study.validate_asset(asset, topic())

    def test_malformed_evidence_record_is_a_validation_error(self):
        asset, evidence = study.make_asset(candidate(), topic(), "test", "test")
        evidence["evidence"][0] = "not an evidence object"
        with self.assertRaisesRegex(study.ValidationError, "object"):
            study.validate_evidence(asset, topic(), evidence)

    def test_imported_candidates_require_matching_source_and_record_model(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            prepared = root / "prepared"
            study.compact_write(prepared / "manifest.json", {"chapters": [{"id": "ch-1", "topics": [
                {"id": "ch-1-t-1", "sourceTopicId": 1, "title": "Example", "contentHash": "abc",
                 "contentAsset": "assets/seerah/chapters/001/001.json"}]}]})
            study.compact_write(prepared / "chapters/001/001.json", {"paragraphs": topic()["paragraphs"]})
            raw = candidate()
            raw.update(topicId="ch-1-t-1", sourceHash="stale")
            study.compact_write(root / "candidates/001.json", raw)
            arguments = ["generate", "--prepared", str(prepared), "--output", str(root / "aids"),
                         "--work", str(root / "work"), "--legacy-assets", str(root / "empty"),
                         "--candidates-dir", str(root / "candidates"), "--model", "test-development-model"]
            self.assertEqual(1, study.main(arguments))
            raw["sourceHash"] = "abc"
            study.compact_write(root / "candidates/001.json", raw)
            self.assertEqual(0, study.main(arguments))
            asset = study.read_json(root / "aids/001.json")
            self.assertEqual("test-development-model", asset["provenance"]["model"])
            evidence = study.read_json(root / "work/evidence/001.json")
            study.validate_evidence(asset, topic(), evidence)

    def test_human_review_and_flag_resolution_are_explicit(self):
        raw = candidate()
        raw["reviewFlags"] = ["Check one historical interpretation."]
        asset, _ = study.make_asset(raw, topic(), "test", "test")
        with self.assertRaisesRegex(study.ValidationError, "Human review"):
            study.validate_asset(asset, topic(), require_reviewed=True)
        asset["review"].update(status="approved", reviewer="Test reviewer", reviewedAt="2026-11-26", notes="Checked source.")
        with self.assertRaisesRegex(study.ValidationError, "resolution"):
            study.validate_asset(asset, topic(), require_reviewed=True)
        asset["review"]["resolvedFlags"] = ["Interpretation removed after checking the original paragraph."]
        study.validate_asset(asset, topic(), require_reviewed=True)

    def test_generation_command_resumes_without_running_provider_again(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            prepared = root / "prepared"
            study.compact_write(prepared / "manifest.json", {"chapters": [{"id": "ch-1", "topics": [
                {"id": "ch-1-t-1", "sourceTopicId": 1, "title": "Example", "contentHash": "abc",
                 "contentAsset": "assets/seerah/chapters/001/001.json"}]}]})
            study.compact_write(prepared / "chapters/001/001.json", {"paragraphs": topic()["paragraphs"]})
            fixture = root / "provider.json"
            study.compact_write(fixture, candidate())
            command = json.dumps([sys.executable, "-c", "import pathlib,sys; print(pathlib.Path(sys.argv[1]).read_text())", str(fixture)])
            arguments = ["generate", "--prepared", str(prepared), "--output", str(root / "aids"),
                         "--work", str(root / "work"), "--legacy-assets", str(root / "empty"), "--command-json", command]
            self.assertEqual(0, study.main(arguments))
            self.assertTrue((root / "aids/001.json").exists())
            fixture.unlink()
            self.assertEqual(0, study.main(arguments))
            self.assertEqual(1, study.read_json(root / "work/generation-report.json")["resumed"])
            # An asset without its validation evidence is incomplete, even if
            # the JSON looks valid. Resume must repair rather than certify it.
            study.compact_write(fixture, candidate())
            (root / "work/evidence/001.json").unlink()
            self.assertEqual(0, study.main(arguments))
            self.assertEqual(1, study.read_json(root / "work/generation-report.json")["generated"])

    def test_legacy_audit_reports_missing_sources_and_does_not_approve(self):
        with tempfile.TemporaryDirectory() as temporary:
            root = Path(temporary)
            database = root / "source.sqlite"
            connection = sqlite3.connect(database)
            connection.execute("CREATE TABLE topic(id INTEGER,name TEXT,chapter_id INTEGER,content TEXT)")
            connection.execute("INSERT INTO topic VALUES(1,'Fictional example',1,'The river is blue.')")
            connection.execute("INSERT INTO topic VALUES(2,'Second topic',1,'A second fictional topic.')")
            connection.commit()
            connection.close()
            study.compact_write(root / "assets/ar_raheeq_ch1.json", {"id": "ch-1", "topics": [
                {"id": "ch-1-t-1", "title": "Fictional example", "topicSummary": "A blue river.",
                 "keyPoints": ["Blue"], "quiz": [{"id": "q", "question": "What colour?", "options": ["Blue", "Red", "Green", "White"], "answer": "Blue"}]}]})
            audit = study.audit_legacy(database, root / "assets")
            self.assertEqual(1, audit["counts"]["missingLegacyAids"])
            self.assertEqual(1, audit["counts"]["questionsMissingExplanation"])
            self.assertEqual(0, audit["automaticallyApprovedAids"])


if __name__ == "__main__":
    unittest.main()
