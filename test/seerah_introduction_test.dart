import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/features/islamic_library/models/seerah_introduction.dart';
import 'package:sukoon_launcher/features/islamic_library/providers/introduction_provider.dart';

Map<String, dynamic> _pending() => {
  'schemaVersion': 1,
  'id': 'sealed-nectar-introduction',
  'sections': [
    for (final id in SeerahIntroduction.sectionIds)
      {
        'id': id,
        'status': 'awaiting-source-and-permission',
        'paragraphs': <String>[],
        'source': null,
        'permission': null,
      },
  ],
};

// Nonreligious synthetic metadata for parser tests, never application content
// or evidence of an actual published source, reviewer or permission grant.
Map<String, dynamic> _publishedFixture() => {
  'id': 'author-preface',
  'status': 'available',
  'paragraphs': ['Synthetic parser fixture.'],
  'source': <String, dynamic>{
    'title': 'Parser fixture',
    'author': 'Fixture author',
    'publisher': 'Fixture publisher',
    'edition': 'Fixture edition',
    'locator': 'Fixture page',
    'url': 'https://example.invalid/source',
    'provenance': 'verbatim-published',
    'aiGenerated': false,
    'aiRewritten': false,
    'textSha256': '0' * 64,
  },
  'permission': <String, dynamic>{
    'status': 'verified',
    'offlineAppRedistributionPermitted': true,
    'rightsHolder': 'Fixture holder',
    'license': 'Synthetic parser fixture only',
    'verifiedBy': 'Fixture reviewer',
    'verifiedOn': '2026-11-26',
    'evidenceUrl': 'https://example.invalid/permission',
    'sourceTextSha256': '0' * 64,
  },
};

class _IntroductionBundle extends CachingAssetBundle {
  final requests = <String>[];

  @override
  Future<ByteData> load(String key) async => throw UnimplementedError();

  @override
  Future<String> loadString(String key, {bool cache = true}) async {
    requests.add(key);
    expect(cache, isFalse);
    return jsonEncode(_pending());
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('pending introduction contains only the three separate section IDs', () {
    final introduction = SeerahIntroduction.fromJson(_pending());
    expect(introduction.hasAvailableText, isFalse);
    expect(
      introduction.sections.map((section) => section.id),
      SeerahIntroduction.sectionIds,
    );
    expect(introduction.sections.every((s) => s.paragraphs.isEmpty), isTrue);
    expect(() => introduction.sections.clear(), throwsUnsupportedError);
  });

  test('introduction loader reads only its own asset on demand', () async {
    final bundle = _IntroductionBundle();
    expect(bundle.requests, isEmpty);
    final introduction = await loadSeerahIntroduction(bundle);
    expect(bundle.requests, ['assets/seerah/introduction.json']);
    expect(introduction.hasAvailableText, isFalse);
  });

  test('pending sections reject prose and source claims', () {
    for (final field in ['paragraphs', 'source', 'permission']) {
      final json = _pending();
      json['sections'][0][field] = field == 'paragraphs'
          ? ['Unlicensed fixture text']
          : {'claim': 'unverified fixture'};
      expect(() => SeerahIntroduction.fromJson(json), throwsFormatException);
    }
  });

  test(
    'catalog rejects changed chapter-like or duplicate section identities',
    () {
      final json = _pending();
      json['sections'][0]['id'] = 'ch-1';
      expect(() => SeerahIntroduction.fromJson(json), throwsFormatException);
      json['sections'][0]['id'] = 'author-preface';
      expect(() => SeerahIntroduction.fromJson(json), throwsFormatException);
    },
  );

  test('published parser requires all source and permission fields', () {
    expect(
      SeerahIntroductionSection.fromJson(_publishedFixture()).available,
      isTrue,
    );
    for (final field in ['source', 'permission']) {
      final json = _publishedFixture()..remove(field);
      expect(
        () => SeerahIntroductionSection.fromJson(json),
        throwsFormatException,
      );
    }
    for (final field in [
      'rightsHolder',
      'license',
      'verifiedBy',
      'verifiedOn',
      'evidenceUrl',
      'sourceTextSha256',
    ]) {
      final json = _publishedFixture();
      json['permission'].remove(field);
      expect(
        () => SeerahIntroductionSection.fromJson(json),
        throwsFormatException,
        reason: 'Missing permission field $field',
      );
    }
  });

  test('AI generated, rewritten or unrecorded provenance cannot be loaded', () {
    for (final field in ['aiGenerated', 'aiRewritten']) {
      for (final value in [true, null]) {
        final json = _publishedFixture();
        json['source'][field] = value;
        expect(
          () => SeerahIntroductionSection.fromJson(json),
          throwsFormatException,
        );
      }
    }
    final json = _publishedFixture();
    json['source']['provenance'] = 'ai-summary';
    expect(
      () => SeerahIntroductionSection.fromJson(json),
      throwsFormatException,
    );
  });

  test('unverified, mismatched and nonredistributable grants fail closed', () {
    for (final change in [
      {'status': 'pending'},
      {'offlineAppRedistributionPermitted': false},
      {'sourceTextSha256': '1' * 64},
      {'evidenceUrl': 'http://example.invalid/permission'},
    ]) {
      final json = _publishedFixture();
      json['permission'].addAll(change);
      expect(
        () => SeerahIntroductionSection.fromJson(json),
        throwsFormatException,
      );
    }
  });
}
