#!/usr/bin/env python3
"""Measure Indonesian resource coverage; retain explicitly recorded QA outcomes.

Run after the checks documented in docs/localization/adding-a-language.md.
This measures resource parity, not translation quality or device behavior.
"""
from __future__ import annotations

import argparse
from datetime import datetime
import hashlib
import json
from pathlib import Path
import re
import struct
import subprocess
import xml.etree.ElementTree as ET
from zoneinfo import ZoneInfo

ROOT = Path(__file__).resolve().parents[1]


def git(*args: str) -> bytes:
    return subprocess.check_output(['git', *args], cwd=ROOT, stderr=subprocess.PIPE)


def arb(path: Path) -> dict:
    return json.loads(path.read_text())


def messages(data: dict) -> dict:
    return {key: value for key, value in data.items() if not key.startswith('@')}


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--baseline', default='codex/publish-sukoon24nov')
    parser.add_argument('--output', type=Path,
                        default=ROOT / 'docs/localization/indonesian-coverage.json')
    args = parser.parse_args()
    output = args.output if args.output.is_absolute() else ROOT / args.output
    previous = json.loads(output.read_text()) if output.exists() else {}
    catalogues = {locale: arb(ROOT / f'lib/l10n/app_{locale}.arb')
                  for locale in ('en', 'ar', 'id')}
    source = messages(catalogues['en'])
    target = messages(catalogues['id'])
    exceptions = arb(ROOT / 'tool/indonesian_translation_exceptions.json')
    identical = sorted(key for key in source.keys() & target.keys()
                       if source[key] == target[key])
    resources = {}
    for locale, folder in [('en', 'values'), ('ar', 'values-ar'), ('id', 'values-in')]:
        path = ROOT / f'android/app/src/main/res/{folder}/strings.xml'
        elements = list(ET.parse(path).getroot())
        resources[locale] = {
            'path': str(path.relative_to(ROOT)),
            'strings': sum(item.tag == 'string' for item in elements),
            'plural_resources': sum(item.tag == 'plurals' for item in elements),
            'resource_entries': len(elements),
            'sha256': hashlib.sha256(path.read_bytes()).hexdigest(),
        }
    native_source = {e.attrib['name'] for e in ET.parse(
        ROOT / 'android/app/src/main/res/values/strings.xml').getroot()}
    native_target = {e.attrib['name'] for e in ET.parse(
        ROOT / 'android/app/src/main/res/values-in/strings.xml').getroot()}
    preservation = {'baseline_ref': args.baseline}
    try:
        preservation['baseline_commit'] = git('rev-parse', '--verify', args.baseline).decode().strip()
        preservation['original_arb_entries'] = {}
        for locale in ('en', 'ar'):
            path = f'lib/l10n/app_{locale}.arb'
            old = json.loads(git('show', f'{args.baseline}:{path}'))
            current = catalogues[locale]
            changed = sorted(k for k, value in old.items() if current.get(k) != value)
            preservation['original_arb_entries'][locale] = {
                'entries_including_metadata': len(old),
                'message_keys': len(messages(old)),
                'changed_or_removed_entries': changed,
                'added_messages': len(messages(current).keys() - messages(old).keys()),
            }
        assets = git('ls-tree', '-r', args.baseline, '--', 'assets').decode().splitlines()
        changed_assets = []
        for line in assets:
            metadata, name = line.split('\t', 1)
            expected = metadata.split()[2]
            path = ROOT / name
            if not path.is_file():
                changed_assets.append(name)
                continue
            data = path.read_bytes()
            actual = hashlib.sha1(f'blob {len(data)}\0'.encode() + data).hexdigest()
            if actual != expected:
                changed_assets.append(name)
        preservation['baseline_tracked_assets'] = {
            'files': len(assets), 'changed_or_removed': changed_assets,
            'scope': 'Original tracked assets only; new files are not counted as modifications.',
        }
        preservation['status'] = 'passed' if not changed_assets and all(
            not item['changed_or_removed_entries']
            for item in preservation['original_arb_entries'].values()) else 'failed'
    except subprocess.CalledProcessError:
        preservation['status'] = 'baseline_unavailable'

    screenshots = []
    for path in sorted((ROOT / 'docs/localization/screenshots').glob('id_widget_*.png')):
        data = path.read_bytes()
        width, height = struct.unpack('>II', data[16:24])
        screenshots.append({'path': str(path.relative_to(ROOT)), 'width': width,
                            'height': height, 'sha256': hashlib.sha256(data).hexdigest()})
    listing = (ROOT / 'docs/localization/id-play-store.md').read_text()
    listing_lengths = {}
    for heading, limit in [('Judul aplikasi', 30), ('Deskripsi singkat', 80),
                           ('Deskripsi lengkap', 4000)]:
        match = re.search(r'^## ' + re.escape(heading) + r'\n\n(.*?)(?=\n## |\Z)',
                          listing, re.M | re.S)
        value = match.group(1).strip() if match else ''
        listing_lengths[heading] = {'characters': len(value), 'limit': limit,
                                    'within_limit': bool(value) and len(value) <= limit}
    result = {
        'schema_version': 1,
        'recorded_on': datetime.now(ZoneInfo('Asia/Kolkata')).date().isoformat(),
        'measurement_command': 'python3 tool/report_indonesian_coverage.py',
        'scope': 'Resource coverage is not a claim of complete screen, religious-content, or device QA.',
        'arb': {
            'source_locale': 'en',
            'catalogues': {locale: {'messages': len(messages(data)),
                'metadata_entries': len(data) - len(messages(data)),
                'sha256': hashlib.sha256((ROOT / f'lib/l10n/app_{locale}.arb').read_bytes()).hexdigest()}
                for locale, data in catalogues.items()},
            'missing_indonesian_keys': sorted(source.keys() - target.keys()),
            'extra_indonesian_keys': sorted(target.keys() - source.keys()),
            'nonempty_indonesian_messages': sum(isinstance(v, str) and bool(v.strip())
                                                for v in target.values()),
            'resource_key_coverage_percent': round(100 * len(source.keys() & target.keys()) / len(source), 4),
            'identical_to_english': len(identical),
            'reviewed_identical_messages': len(exceptions['identical_messages']),
            'unexpected_identical_keys': sorted(set(identical) - exceptions['identical_messages'].keys()),
            'labeled_english_religious_fallbacks': sorted(exceptions['english_source_fallbacks']),
            'source_different_messages_excluding_religious_fallbacks': len(target) - len(identical) - len(exceptions['english_source_fallbacks']),
        },
        'android': {'catalogues': resources,
                    'missing_indonesian_keys': sorted(native_source - native_target),
                    'extra_indonesian_keys': sorted(native_target - native_source),
                    'resource_key_coverage_percent': round(100 * len(native_source & native_target) / len(native_source), 4)},
        'preservation': preservation,
        'screenshots': {'kind': 'Flutter widget captures with mocked platform channels',
                        'files_written': len(screenshots), 'files': screenshots,
                        'review_status': previous.get('screenshots', {}).get('review_status', 'pending'),
                        'reviewed_files': previous.get('screenshots', {}).get('reviewed_files', [])},
        'play_store_draft': {'published': False, 'character_counts': listing_lengths},
        'verification': previous.get('verification', {}),
        'limitations': previous.get('limitations', []),
    }
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, ensure_ascii=False, indent=2) + '\n')
    try:
        output_label = output.relative_to(ROOT)
    except ValueError:
        output_label = output
    print(f'Wrote {output_label}: {len(target)}/{len(source)} ARB keys; '
          f'{len(native_target)}/{len(native_source)} Android resources; '
          f'{len(screenshots)} widget PNGs; preservation {preservation["status"]}.')


if __name__ == '__main__':
    main()
