#!/usr/bin/env python3
"""Package prepared content for a local app update, QA or verified release.

No source database, HTML, evidence excerpts or generation tools enter the app.
Preview uses a separate project copy and the existing isolated Android QA ID.
Local updates this project's assets without asserting redistribution permission.
"""
from __future__ import annotations

import argparse
import copy
import hashlib
import json
from pathlib import Path
import re
import shutil

from generate_study_aids import aid_path, coverage
from prepare_content import assert_rights, compact

ROOT = Path(__file__).resolve().parents[2]
PREVIEW_STAMP = '.seerah-private-preview'


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def asset_path(prepared, asset):
    prefix = 'assets/seerah/'
    if not isinstance(asset, str) or not asset.startswith(prefix):
        raise ValueError('Unexpected content asset location')
    path = (prepared / asset[len(prefix):]).resolve()
    if not path.is_relative_to(prepared.resolve()) or not path.is_file():
        raise ValueError('Missing content asset or path outside prepared directory')
    return path


def check_content(prepared, aids, evidence, *, rights_file=None, publish=False, local=False, require_reviewed=False):
    if publish and local:
        raise ValueError('Local integration and public publication are separate modes')
    manifest = copy.deepcopy(read(prepared / 'manifest.json'))
    if publish:
        rights = assert_rights(rights_file, manifest.get('sourceSha256'))
        manifest['distribution'] = 'verified'
        manifest['sourceEdition'] = rights['edition']
    elif local:
        manifest['distribution'] = 'private-local-unverified-rights'
    else:
        manifest['distribution'] = 'private-preview-unverified-rights'
    chapters = manifest['chapters']
    entries = [t for c in chapters for t in c['topics']]
    if len(chapters) != 48 or len(entries) != 193:
        raise ValueError('Expected the complete 48-chapter, 193-topic source')
    if not re.fullmatch(r'[0-9a-f]{64}', manifest.get('sourceSha256', '')):
        raise ValueError('Expected an exact source SHA-256')
    if [c['number'] for c in chapters] != list(range(1, 49)) or any(c['id'] != f'ch-{c["number"]}' for c in chapters):
        raise ValueError('Chapter identity/order differs from the source')
    if [t['sourceTopicId'] for t in entries] != list(range(1, 194)):
        raise ValueError('Topic source identity/order differs from the source')
    for chapter in chapters:
        for ordinal, topic in enumerate(chapter['topics'], 1):
            if topic['id'] != f'ch-{chapter["number"]}-t-{ordinal}':
                raise ValueError('Topic identity/order differs from the stable catalog')
            if topic['contentAsset'] != f'assets/seerah/chapters/{chapter["number"]:03d}/{ordinal:03d}.json':
                raise ValueError('Unexpected source topic asset location')
            if topic['studyAsset'] != f'assets/seerah/study_aids/{topic["sourceTopicId"]:03d}.json':
                raise ValueError('Unexpected source study asset location')
    planned = {}
    for topic in entries:
        path = asset_path(prepared, topic['contentAsset'])
        payload = read(path)
        digest = hashlib.sha256(compact(payload['paragraphs']).encode()).hexdigest()
        if payload['id'] != topic['id'] or digest != topic['contentHash'] or digest != payload['contentHash']:
            raise ValueError('Content identity/hash mismatch')
        topic['studyAvailable'] = True
        planned[topic['contentAsset'].removeprefix('assets/seerah/')] = path.read_bytes()
    result = coverage(prepared, aids, require_reviewed, evidence)
    counts = result['counts']
    if counts['valid'] != 193 or counts['missing'] or counts['invalid'] or counts['exactSourceEvidenceVerified'] != 579:
        raise ValueError('Study-aid validation failed; run generate_study_aids.py validate for details')
    for topic in entries:
        planned[topic['studyAsset'].removeprefix('assets/seerah/')] = aid_path(aids, topic).read_bytes()
    index_path = asset_path(prepared, 'assets/seerah/search_index.json')
    index = read(index_path)
    if (index.get('version') != 1 or index.get('contentVersion') != manifest.get('contentVersion')
            or index.get('topics') != [t['id'] for t in entries] or not isinstance(index.get('terms'), dict)):
        raise ValueError('Search index does not match the prepared catalog')
    for term, postings in index['terms'].items():
        if (not isinstance(term, str) or not term or not isinstance(postings, list) or not postings
                or any(type(i) is not int or not 0 <= i < len(entries) for i in postings)
                or postings != sorted(set(postings))):
            raise ValueError('Invalid search index postings')
    planned['search_index.json'] = index_path.read_bytes()
    planned['manifest.json'] = compact(manifest).encode()
    return manifest, result, planned


def register_chapters(pubspec, manifest):
    # Replace only English chapter registrations, retaining Hinglish and all
    # unrelated application assets. Flutter does not recurse asset directories.
    pattern = r'^    - assets/seerah/chapters/\d{3}/\s*\n'
    replacement = ''.join(f'    - assets/seerah/chapters/{c["number"]:03d}/\n' for c in manifest['chapters'])
    if not re.search(pattern, pubspec, re.M):
        raise ValueError('Expected existing Seerah chapter assets in pubspec')
    first = True

    def replace(_):
        nonlocal first
        value = replacement if first else ''
        first = False
        return value

    return re.sub(pattern, replace, pubspec, flags=re.M)


def preview_project(repo, destination):
    destination = destination.resolve()
    if destination == repo.resolve() or repo.resolve().is_relative_to(destination):
        raise ValueError('Preview destination must be a separate project directory')
    stamp = destination / PREVIEW_STAMP
    if destination.exists() and any(destination.iterdir()) and not stamp.exists():
        raise ValueError('Refusing to overwrite a directory not created as a Seerah preview')
    destination.mkdir(parents=True, exist_ok=True)
    # Copy only build inputs; do not copy private keys, source corpora, .git,
    # previous builds or developer credentials. Preserve preview build caches.
    ignored = shutil.ignore_patterns('.gradle', 'build', '.cxx', '.DS_Store',
                                     'key.properties', '*.jks', '*.keystore',
                                     'GeneratedPluginRegistrant.java')
    for name in ('android', 'assets', 'lib', 'integration_test', 'test_driver'):
        shutil.copytree(repo / name, destination / name, dirs_exist_ok=True, ignore=ignored)
    for name in ('pubspec.yaml', 'pubspec.lock', 'l10n.yaml', 'analysis_options.yaml', '.metadata'):
        shutil.copy2(repo / name, destination / name)
    gradle_properties = destination / 'android/gradle.properties'
    properties = re.sub(r'^\s*sukoonQa\s*=.*\n?', '', gradle_properties.read_text(), flags=re.M)
    gradle_properties.write_text(properties.rstrip() + '\n\n# Private Seerah preview always uses the isolated QA package.\nsukoonQa=true\n')
    stamp.write_text('Private Seerah QA project; never distribute this build.\n')
    return destination


def package(repo, prepared, aids, evidence, *, preview=None, local=False, rights_file=None, require_reviewed=False):
    if local and preview is not None:
        raise ValueError('Local integration cannot target a preview project')
    # All validation, including release rights/review gates, precedes mutations.
    manifest, validation, planned = check_content(prepared, aids, evidence,
                                                 rights_file=rights_file, publish=preview is None and not local,
                                                 local=local,
                                                 require_reviewed=require_reviewed)
    pubspec = register_chapters((repo / 'pubspec.yaml').read_text(), manifest)
    target = preview_project(repo, preview) if preview is not None else repo
    base = target / 'assets/seerah'
    for name in ('chapters', 'study_aids'):
        directory = base / name
        if directory.exists():
            shutil.rmtree(directory)
    for relative, data in planned.items():
        path = base / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
    (target / 'pubspec.yaml').write_text(pubspec)
    return {'project': str(target.resolve()), 'privatePreview': preview is not None,
            'privateLocal': local,
            'chapters': 48, 'topics': 193, 'questions': validation['counts']['questions'],
            'hasPendingStudyReview': validation['counts']['approved'] != 193,
            'reviewedStudyPolicy': require_reviewed,
            'distribution': manifest['distribution']}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['local', 'preview', 'publish'])
    parser.add_argument('--prepared', type=Path, default=ROOT / 'build/seerah_prepared')
    parser.add_argument('--aids', type=Path, default=ROOT / 'content/seerah/study_aids')
    parser.add_argument('--evidence', type=Path, default=ROOT / 'content/seerah/evidence')
    parser.add_argument('--output', type=Path, help='Separate project directory (preview only)')
    parser.add_argument('--rights-file', type=Path)
    parser.add_argument('--require-reviewed', action='store_true',
                        help='Opt in to requiring recorded human approval of every aid')
    args = parser.parse_args()
    if args.mode != 'preview' and args.output is not None:
        parser.error('local/publish update this project; --output is for private previews only')
    preview = (args.output or ROOT / 'build/seerah_preview') if args.mode == 'preview' else None
    try:
        print(compact(package(ROOT, args.prepared, args.aids, args.evidence,
                              preview=preview, local=args.mode == 'local', rights_file=args.rights_file,
                              require_reviewed=args.require_reviewed)))
    except (ValueError, OSError, KeyError) as error:
        parser.exit(1, f'Packaging refused: {error}\n')


if __name__ == '__main__':
    main()
