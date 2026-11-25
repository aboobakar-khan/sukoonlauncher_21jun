#!/usr/bin/env python3
"""Validate ARB/Android localization contracts without third-party dependencies.

Run from any directory: python3 tool/check_translations.py
Flutter's own generator remains the authoritative ICU/code-generation check.
"""
from __future__ import annotations

import json
from pathlib import Path
import re
import sys
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
ERRORS: list[str] = []


def fail(message: str) -> None:
    ERRORS.append(message)


def unique_object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"duplicate JSON key: {key}")
        result[key] = value
    return result


class IcuMessage:
    """Parse arguments and nested plural/select branches, never translating text."""

    def __init__(self, source: str):
        self.source = source
        self.index = 0
        self.arguments: dict[str, str] = {}
        self.branches: list[tuple[str, str, set[str]]] = []
        self.message()
        if self.index != len(source):
            raise ValueError("unexpected closing brace")

    def spaces(self):
        while self.index < len(self.source) and self.source[self.index].isspace():
            self.index += 1

    def message(self, nested=False):
        while self.index < len(self.source):
            char = self.source[self.index]
            if char == '}':
                if not nested:
                    raise ValueError("unexpected closing brace")
                self.index += 1
                return
            if char == '{':
                self.index += 1
                self.argument()
            else:
                self.index += 1
        if nested:
            raise ValueError("unclosed message branch")

    def argument(self):
        self.spaces()
        match = re.match(r'[A-Za-z_][A-Za-z_0-9]*', self.source[self.index:])
        if not match:
            raise ValueError("invalid argument name")
        name = match.group()
        self.index += len(name)
        self.spaces()
        if self.index >= len(self.source):
            raise ValueError(f"unclosed argument {name}")
        if self.source[self.index] == '}':
            self.arguments.setdefault(name, 'simple')
            self.index += 1
            return
        if self.source[self.index] != ',':
            raise ValueError(f"invalid argument {name}")
        self.index += 1
        self.spaces()
        start = self.index
        while self.index < len(self.source) and self.source[self.index] not in ',}':
            self.index += 1
        kind = self.source[start:self.index].strip()
        # A plural control can also appear as a simple interpolation in a branch.
        prior = self.arguments.get(name)
        if prior and prior not in ('simple', kind):
            raise ValueError(f"inconsistent argument types for {name}")
        self.arguments[name] = kind
        if kind not in ('plural', 'selectordinal', 'select'):
            while self.index < len(self.source) and self.source[self.index] != '}':
                self.index += 1
            if self.index == len(self.source):
                raise ValueError(f"unclosed argument {name}")
            self.index += 1
            return
        if self.index >= len(self.source) or self.source[self.index] != ',':
            raise ValueError(f"missing branches for {name}")
        self.index += 1
        selectors: set[str] = set()
        while True:
            self.spaces()
            if self.source.startswith('offset:', self.index):
                offset = re.match(r'offset:\s*\d+', self.source[self.index:])
                if not offset:
                    raise ValueError(f"invalid plural offset for {name}")
                self.index += len(offset.group())
                continue
            if self.index >= len(self.source):
                raise ValueError(f"unclosed plural/select {name}")
            if self.source[self.index] == '}':
                self.index += 1
                break
            selector = re.match(r'(?:=\d+|[A-Za-z_][A-Za-z_0-9]*)', self.source[self.index:])
            if not selector:
                raise ValueError(f"invalid selector in {name}")
            value = selector.group()
            if value in selectors:
                raise ValueError(f"duplicate selector {value} in {name}")
            selectors.add(value)
            self.index += len(value)
            self.spaces()
            if self.index >= len(self.source) or self.source[self.index] != '{':
                raise ValueError(f"missing body for {name}/{value}")
            self.index += 1
            self.message(nested=True)
        if 'other' not in selectors:
            raise ValueError(f"{name} requires an other branch")
        self.branches.append((name, kind, selectors))


def read_arb(path: Path):
    data = json.loads(path.read_text(), object_pairs_hook=unique_object)
    messages = {key: value for key, value in data.items() if not key.startswith('@')}
    parsed = {}
    for key, message in messages.items():
        if not isinstance(message, str) or not message.strip():
            fail(f"{path.name}:{key}: translation must be a nonempty string")
            continue
        try:
            parsed[key] = IcuMessage(message)
        except ValueError as error:
            fail(f"{path.name}:{key}: {error}")
    return data, messages, parsed


def check_arbs():
    directory = ROOT / 'lib/l10n'
    template, messages, parsed = read_arb(directory / 'app_en.arb')
    for path in sorted(directory.glob('app_*.arb')):
        if path.name == 'app_en.arb':
            continue
        data, target, target_parsed = read_arb(path)
        expected_locale = path.stem.removeprefix('app_')
        if data.get('@@locale') != expected_locale:
            fail(f"{path.name}: @@locale must be {expected_locale}")
        for missing in sorted(messages.keys() - target.keys()):
            fail(f"{path.name}: missing key {missing}")
        for extra in sorted(target.keys() - messages.keys()):
            fail(f"{path.name}: extra key {extra}")
        for key in parsed.keys() & target_parsed.keys():
            source_args = parsed[key].arguments
            translated_args = target_parsed[key].arguments
            if source_args != translated_args:
                fail(f"{path.name}:{key}: argument mismatch {source_args} vs {translated_args}")
            declared = set(template.get('@' + key, {}).get('placeholders', {}))
            if declared != set(source_args):
                fail(f"app_en.arb:{key}: placeholder metadata mismatch {declared} vs {set(source_args)}")
            source_selects = {name: values for name, kind, values in parsed[key].branches if kind == 'select'}
            target_selects = {name: values for name, kind, values in target_parsed[key].branches if kind == 'select'}
            if source_selects != target_selects:
                fail(f"{path.name}:{key}: select branches must retain source domain values")
        if expected_locale == 'id':
            check_indonesian(messages, target, parsed, target_parsed)
    print(f"ARB: {len(messages)} English messages checked against every additional locale.")


def check_indonesian(source, target, parsed_source, parsed_target):
    """Reject accidental fallback while recording deliberate shared vocabulary."""
    review = json.loads((ROOT / 'tool/indonesian_translation_exceptions.json').read_text())
    identical = review['identical_messages']
    fallbacks = review['english_source_fallbacks']
    for key, value in target.items():
        if key not in source:
            continue
        if value == source[key] and key not in identical:
            fail(f"app_id.arb:{key}: unexpected unchanged English message")
        if key in identical and (value != source[key] or not identical[key].strip()):
            fail(f"app_id.arb:{key}: stale/undocumented shared-term exception")
        has_fallback = 'Terjemahan sumber (Inggris)' in value or 'Judul sumber (Inggris)' in value
        if has_fallback != (key in fallbacks):
            fail(f"app_id.arb:{key}: source fallback must be explicitly reviewed")
        # Exact Arabic codepoints/diacritics remain source data, not UI copy.
        for arabic in re.findall(r'[\u0600-\u06ff\u0750-\u077f\u08a0-\u08ff]+', source[key]):
            if arabic not in value:
                fail(f"app_id.arb:{key}: Arabic source text changed")
        if key in parsed_source and key in parsed_target:
            explicit = {name: {v for v in values if v.startswith('=')}
                        for name, kind, values in parsed_source[key].branches
                        if kind in ('plural', 'selectordinal')}
            actual = {name: values for name, kind, values in parsed_target[key].branches
                      if kind in ('plural', 'selectordinal')}
            for name, values in explicit.items():
                if not values.issubset(actual.get(name, set())):
                    fail(f"app_id.arb:{key}: explicit plural counts must be retained")
    if set(identical) - set(target) or set(fallbacks) - set(target):
        fail('Indonesian exception list contains unknown keys')
    print(f"Indonesian: {len(target)} keys; {len(identical)} reviewed shared terms; "
          f"{len(fallbacks)} labeled religious source fallbacks.")


FORMAT = re.compile(r'%(?:(\d+)\$)?[-#+ 0,(]*\d*(?:\.\d+)?([a-zA-Z%])')


def placeholders(text):
    output = set()
    implicit = 0
    for position, kind in FORMAT.findall(text):
        if kind in ('%', 'n'):
            continue
        implicit += 1
        output.add((int(position) if position else implicit, kind.lower()))
    return output


def read_android(path):
    values = {}
    for node in ET.parse(path).getroot():
        name = node.attrib.get('name')
        if not name:
            continue
        if name in values:
            fail(f"{path}: duplicate resource {name}")
        if node.tag == 'string':
            text = ''.join(node.itertext())
            if node.attrib.get('formatted') == 'false':
                text = text.replace('%', '%%')
            values[name] = ('string', {text})
        elif node.tag == 'plurals':
            quantities = {item.attrib['quantity'] for item in node}
            if 'other' not in quantities:
                fail(f"{path}:{name}: plural needs other")
            if path.parent.name == 'values-ar' and quantities != {'zero', 'one', 'two', 'few', 'many', 'other'}:
                fail(f"{path}:{name}: Arabic native plural needs all six categories")
            values[name] = ('plurals', {''.join(item.itertext()) for item in node})
    return values


def check_android():
    base = ROOT / 'android/app/src/main'
    source = read_android(base / 'res/values/strings.xml')
    for path in sorted((base / 'res').glob('values-*/strings.xml')):
        target = read_android(path)
        for missing in sorted(source.keys() - target.keys()):
            fail(f"{path.parent.name}: missing native key {missing}")
        for extra in sorted(target.keys() - source.keys()):
            fail(f"{path.parent.name}: extra native key {extra}")
        for key in source.keys() & target.keys():
            kind, texts = source[key]
            target_kind, translated_texts = target[key]
            if kind != target_kind:
                fail(f"{path}:{key}: resource type changed")
            expected = set().union(*(placeholders(text) for text in texts))
            actual = set().union(*(placeholders(text) for text in translated_texts))
            if expected != actual:
                fail(f"{path}:{key}: native format placeholder mismatch {expected} vs {actual}")
    for path in (base / 'kotlin').rglob('*.kt'):
        for kind, name in re.findall(r'R\.(string|plurals)\.(\w+)', path.read_text()):
            if name not in source or source[name][0] != kind:
                fail(f"{path.name}: unknown R.{kind}.{name}")
    print(f"Android: {len(source)} source resources checked for parity and format arguments.")


def main():
    try:
        check_arbs()
        check_android()
    except (ValueError, OSError, ET.ParseError, KeyError, TypeError) as error:
        fail(str(error))
    if ERRORS:
        print('\n'.join(ERRORS), file=sys.stderr)
        print(f"Translation validation failed: {len(ERRORS)} issue(s).", file=sys.stderr)
        return 1
    print('Translation contracts passed.')
    return 0


if __name__ == '__main__':
    sys.exit(main())
