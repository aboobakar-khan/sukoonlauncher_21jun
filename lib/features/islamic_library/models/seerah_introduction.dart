/// Separate from the original chapter catalog and its saved progress IDs.
/// Available passages must be verbatim published text with a recorded grant.
class SeerahIntroduction {
  static const sectionIds = [
    'why-study-seerah',
    'about-book',
    'author-preface',
  ];

  final List<SeerahIntroductionSection> sections;

  const SeerahIntroduction._(this.sections);

  bool get hasAvailableText => sections.any((section) => section.available);

  factory SeerahIntroduction.fromJson(Map<String, dynamic> json) {
    if (json['schemaVersion'] != 1 ||
        json['id'] != 'sealed-nectar-introduction' ||
        json['sections'] is! List) {
      throw const FormatException('Invalid introduction catalog');
    }
    final rows = json['sections'] as List;
    if (rows.length != sectionIds.length) {
      throw const FormatException('Introduction sections do not match');
    }
    final sections = <SeerahIntroductionSection>[];
    for (var i = 0; i < rows.length; i++) {
      if (rows[i] is! Map<String, dynamic> || rows[i]['id'] != sectionIds[i]) {
        throw const FormatException('Introduction section identity differs');
      }
      sections.add(SeerahIntroductionSection.fromJson(rows[i]));
    }
    return SeerahIntroduction._(List.unmodifiable(sections));
  }
}

class SeerahIntroductionSection {
  final String id;
  final bool available;
  final List<String> paragraphs;
  final Map<String, dynamic>? source;
  final Map<String, dynamic>? permission;

  const SeerahIntroductionSection._({
    required this.id,
    required this.available,
    required this.paragraphs,
    this.source,
    this.permission,
  });

  factory SeerahIntroductionSection.fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final paragraphs = json['paragraphs'];
    if (!SeerahIntroduction.sectionIds.contains(id) || paragraphs is! List) {
      throw const FormatException('Invalid introduction section');
    }
    if (json['status'] == 'awaiting-source-and-permission') {
      // Do not silently hide or package unlicensed/reconstructed prose.
      if (paragraphs.isNotEmpty ||
          json['source'] != null ||
          json['permission'] != null) {
        throw const FormatException('Pending introduction contains material');
      }
      return SeerahIntroductionSection._(
        id: id as String,
        available: false,
        paragraphs: const [],
      );
    }
    if (json['status'] != 'available' ||
        paragraphs.isEmpty ||
        paragraphs.any((p) => p is! String || p.trim().isEmpty)) {
      throw const FormatException('Invalid published introduction text');
    }
    final source = json['source'];
    final permission = json['permission'];
    if (source is! Map<String, dynamic> ||
        permission is! Map<String, dynamic> ||
        source['provenance'] != 'verbatim-published' ||
        source['aiGenerated'] != false ||
        source['aiRewritten'] != false ||
        permission['status'] != 'verified' ||
        permission['offlineAppRedistributionPermitted'] != true) {
      throw const FormatException('Published source and permission required');
    }
    for (final key in ['title', 'author', 'publisher', 'edition', 'locator']) {
      _requiredText(source, key);
    }
    for (final key in ['rightsHolder', 'license', 'verifiedBy', 'verifiedOn']) {
      _requiredText(permission, key);
    }
    _requiredHttps(source, 'url');
    _requiredHttps(permission, 'evidenceUrl');
    final hash = _requiredText(source, 'textSha256');
    if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(hash) ||
        permission['sourceTextSha256'] != hash ||
        !RegExp(
          r'^\d{4}-\d{2}-\d{2}$',
        ).hasMatch(permission['verifiedOn'] as String) ||
        DateTime.tryParse(permission['verifiedOn'] as String) == null) {
      throw const FormatException('Permission does not identify exact source');
    }
    // The build-time contract checks the actual UTF-8 paragraph digest. A JSON
    // record alone never establishes the truth of a claimed external grant.
    return SeerahIntroductionSection._(
      id: id as String,
      available: true,
      paragraphs: List<String>.unmodifiable(paragraphs),
      source: Map.unmodifiable(source),
      permission: Map.unmodifiable(permission),
    );
  }

  static String _requiredText(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is! String || value.trim().isEmpty) {
      throw FormatException('Introduction metadata missing $key');
    }
    return value;
  }

  static void _requiredHttps(Map<String, dynamic> json, String key) {
    final uri = Uri.tryParse(_requiredText(json, key));
    if (uri == null || uri.scheme != 'https' || uri.host.isEmpty) {
      throw const FormatException('Introduction evidence must use HTTPS');
    }
  }
}
