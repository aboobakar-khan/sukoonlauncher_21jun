"""Regression cases for the dependency and compiled-artifact billing guard."""
import contextlib
import io
from pathlib import Path
import tempfile
import unittest

import verify_no_billing as guard


class BillingGuardTest(unittest.TestCase):
    def test_detects_direct_transitive_and_obfuscated_original_sdk_evidence(self):
        for report in (
            "  in_app_purchase_android: 0.4.0",
            "|    \\--- com.android.billingclient:billing-ktx:7.1.1",
            "P d 1 2 3 com.revenuecat.purchases",
            "Lcom/android/vending/billing/IInAppBillingService;",
            "com.android.billingclient.api.BillingClient -> a.b:",
        ):
            with self.subTest(report=report):
                self.assertTrue(guard.evidence_in_text(report))

    def test_telephony_subscription_and_play_update_review_are_allowed(self):
        text = """android.telephony.SubscriptionManager
com.google.android.play:app-update:2.1.0
com.google.android.play:review:2.0.2
in_app_update: 4.2.5
in_app_review: 2.0.11
shared_preferences: 2.5.4"""
        self.assertEqual(guard.evidence_in_text(text), [])

    def test_compiled_manifest_permission_metadata_and_legacy_service_fail(self):
        for declaration in (
            '<uses-permission android:name="com.android.vending.BILLING"/>',
            '<application><meta-data android:name="com.google.android.play.billingclient.version" android:value="7.1.1"/></application>',
            '<application><service android:name="com.android.vending.billing.IInAppBillingService"/></application>',
        ):
            text = '<manifest xmlns:android="http://schemas.android.com/apk/res/android">' + declaration + '</manifest>'
            with self.subTest(declaration=declaration):
                self.assertTrue(guard.manifest_findings(text))

    def test_unreadable_or_missing_release_reports_never_pass(self):
        with tempfile.TemporaryDirectory() as directory:
            with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
                self.assertEqual(guard.main(["--root", directory, "--release"]), 1)
                self.assertEqual(guard.main(["--root", directory, "--manifest", str(Path(directory) / "missing.xml")]), 1)

    def test_source_dependency_comments_do_not_trigger_but_keys_do(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            spec = root / "pubspec.yaml"
            spec.write_text("# Removed in_app_purchase\ndependencies:\n  in_app_review: ^2.0.0\n")
            self.assertEqual(guard.scan_sources(root), [])
            spec.write_text("dependencies:\n  in_app_purchase: ^3.0.0\n")
            self.assertIn("in_app_purchase", guard.scan_sources(root)[0])

    def test_release_requires_parseable_reports_and_rejects_sdk(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            reports = {
                "pub.txt": "sukoon_launcher 1.2.6+40\ndependencies:\n- in_app_review 2.0.11\n",
                "gradle.txt": "releaseRuntimeClasspath - Runtime classpath of compilation 'release'.\n\\--- androidx.core:core:1.13.1\nBUILD SUCCESSFUL\n",
                "manifest.xml": '<manifest package="com.sukoon.launcher"/>',
                "dex.txt": "P d 1 2 3 android.telephony\nC d 1 2 3 android.telephony.SubscriptionManager\n",
                "mapping.txt": "com.sukoon.launcher.MainActivity -> a.b:\n",
            }
            for name, text in reports.items():
                (root / name).write_text(text)
            argv = ["--root", directory, "--release", "--pub-deps", str(root / "pub.txt"),
                    "--gradle-deps", str(root / "gradle.txt"), "--manifest", str(root / "manifest.xml"),
                    "--dex-packages", str(root / "dex.txt"), "--r8-mapping", str(root / "mapping.txt")]
            with contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
                self.assertEqual(guard.main(argv), 0)
                (root / "mapping.txt").write_text("com.android.billingclient.api.BillingClient -> a.b:\n")
                self.assertEqual(guard.main(argv), 1)
                (root / "mapping.txt").write_text("not a mapping report")
                self.assertEqual(guard.main(argv), 1)
                (root / "mapping.txt").write_text(reports["mapping.txt"])
                (root / "dex.txt").write_text("not a package report")
                self.assertEqual(guard.main(argv), 1)


if __name__ == "__main__":
    unittest.main()
