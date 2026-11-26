#!/usr/bin/env python3
"""Reject billing SDKs without adding dependencies or invoking network/build tools.

With no arguments this checks repository dependencies, Android configuration, and
source manifests. Release mode also requires reports from resolved dependencies,
bundletool, apkanalyzer, and R8; see docs/release/billing-free.md.
"""
from __future__ import annotations

import argparse
from pathlib import Path
import re
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
SDK_NAMES = (
    "in_app_purchase", "in_app_purchase_android", "in_app_purchase_storekit",
    "in_app_purchase_platform_interface", "purchases_flutter",
    "purchases_ui_flutter", "flutter_inapp_purchase", "razorpay_flutter",
)
SDK_PATTERN = re.compile(r"\b(?:" + "|".join(SDK_NAMES) + r")\b")
# Namespace matching also covers slash-separated DEX descriptors and Maven IDs.
NAMESPACE_PATTERN = re.compile(
    r"com[./]android[./]billingclient\b|com[./]revenuecat\b|"
    r"com[./]android[./]vending[./]billing\b|"
    r"io[./]flutter[./]plugins[./]inapppurchase\b|"
    r"com[./]amazon[./]device[./]iap\b|com[./]razorpay\b",
    re.IGNORECASE,
)
DECLARATION_PATTERN = re.compile(
    r"com\.android\.vending\.BILLING\b|"
    r"com\.google\.android\.play\.billingclient\.version\b|"
    r"IInAppBillingService\b"
)
SOURCE_SUFFIXES = {".dart", ".kt", ".java", ".gradle", ".kts", ".toml", ".pro"}


def evidence_in_text(text: str) -> list[str]:
    return sorted({match.group() for pattern in
                   (SDK_PATTERN, NAMESPACE_PATTERN, DECLARATION_PATTERN)
                   for match in pattern.finditer(text)})


def manifest_findings(text: str) -> list[str]:
    """Parse compiled XML rather than searching AAB/DEX binary strings."""
    root = ET.fromstring(text)
    if root.tag != "manifest":
        raise ValueError("expected a manifest XML root")
    return sorted({finding for element in root.iter()
                   for value in element.attrib.values()
                   for finding in evidence_in_text(value)})


def source_files(root: Path):
    for filename in ("pubspec.yaml", "pubspec.lock", ".flutter-plugins-dependencies"):
        path = root / filename
        if path.exists():
            yield path
    for directory in (root / "lib", root / "android"):
        for path in directory.rglob("*"):
            if any(part in {"build", ".gradle", ".cxx"}
                   for part in path.relative_to(directory).parts):
                continue
            if path.is_file() and (path.suffix in SOURCE_SUFFIXES or
                                   path.name == "AndroidManifest.xml"):
                yield path


def scan_sources(root: Path) -> list[str]:
    errors = []
    for path in source_files(root):
        text = path.read_text(encoding="utf-8")
        if path.name == "AndroidManifest.xml":
            matches = manifest_findings(text)
        elif path.name in {"pubspec.yaml", "pubspec.lock"}:
            # Match dependency keys, not explanatory comments about removals.
            matches = [name for name in SDK_NAMES
                       if re.search(r"^\s+" + re.escape(name) + r"\s*:",
                                    text, re.MULTILINE)]
        else:
            matches = evidence_in_text(text)
        if matches:
            errors.append(f"{path.relative_to(root)}: {', '.join(matches)}")
    return errors


def read_report(path: Path) -> str:
    text = path.read_text(encoding="utf-8")
    if not text.strip():
        raise ValueError(f"empty report: {path}")
    return text


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=ROOT)
    parser.add_argument("--release", action="store_true",
                        help="require all release evidence, not just source checks")
    parser.add_argument("--pub-deps", type=Path,
                        help="successful flutter pub deps --style=compact stdout")
    parser.add_argument("--gradle-deps", type=Path,
                        help="successful production RuntimeClasspath dependency report")
    parser.add_argument("--configuration", default="releaseRuntimeClasspath",
                        help="production configuration heading expected in Gradle report")
    parser.add_argument("--manifest", type=Path, action="append", default=[],
                        help="bundletool dump manifest XML; repeat for every AAB module")
    parser.add_argument("--dex-packages", type=Path, action="append", default=[],
                        help="apkanalyzer dex packages --defined-only report; repeat per APK")
    parser.add_argument("--r8-mapping", type=Path,
                        help="mapping.txt from this minified release; checks original class names")
    args = parser.parse_args(argv)
    errors = []
    try:
        errors.extend(scan_sources(args.root.resolve()))
        print("FAIL: repository source/configuration" if errors else
              "PASS: repository source/configuration contains no billing SDK evidence")
        reports = [
            ("resolved Flutter dependencies", args.pub_deps),
            ("production Android runtime dependencies", args.gradle_deps),
            ("R8 original class mapping", args.r8_mapping),
        ]
        for label, path in reports:
            if path is None:
                print(f"NOT VERIFIED: {label}")
                if args.release:
                    errors.append(f"release validation requires {label}")
                continue
            error_count = len(errors)
            text = read_report(path)
            if path == args.pub_deps and not re.search(
                    r"(?:^|\n)(?:dependencies:|[-\s]*sukoon_launcher\b)", text):
                errors.append(f"{path}: not a recognized flutter pub deps report")
            if path == args.gradle_deps:
                if not re.search(r"^" + re.escape(args.configuration) + r"\s+-",
                                 text, re.MULTILINE):
                    errors.append(f"{path}: missing {args.configuration} heading")
                if "BUILD SUCCESSFUL" not in text or " FAILED" in text:
                    errors.append(f"{path}: Gradle dependency resolution did not succeed")
            if path == args.r8_mapping and not re.search(
                    r"^[^#\s].* -> [^\s]+:$", text, re.MULTILINE):
                errors.append(f"{path}: not a recognized R8 class mapping")
            matches = evidence_in_text(text)
            if matches:
                errors.append(f"{path}: {', '.join(matches)}")
            print(f"{'FAIL' if len(errors) > error_count else 'PASS'}: {label} checked ({path})")
        for label, paths in (("compiled module manifests", args.manifest),
                             ("compiled DEX packages", args.dex_packages)):
            if not paths:
                print(f"NOT VERIFIED: {label}")
                if args.release:
                    errors.append(f"release validation requires {label}")
            for path in paths:
                error_count = len(errors)
                text = read_report(path)
                matches = (manifest_findings(text) if paths is args.manifest
                           else evidence_in_text(text))
                if paths is args.dex_packages and not re.search(
                        r"^(?:P|C)\s+", text, re.MULTILINE):
                    errors.append(f"{path}: not a recognized apkanalyzer DEX package report")
                if matches:
                    errors.append(f"{path}: {', '.join(matches)}")
                print(f"{'FAIL' if len(errors) > error_count else 'PASS'}: {label} checked ({path})")
    except (OSError, ValueError, ET.ParseError) as error:
        errors.append(str(error))
    for error in errors:
        print(f"FAIL: {error}", file=sys.stderr)
    if errors:
        return 1
    print("PASS: all supplied billing checks passed" if args.release else
          "PASS: source checks passed; use --release with fresh artifact reports before release")
    return 0


if __name__ == "__main__":
    sys.exit(main())
