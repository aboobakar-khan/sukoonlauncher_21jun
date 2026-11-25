class Verse {
  final int id;
  final String arabic;
  final String? translation;

  /// Source language only; independent of the application's interface locale.
  /// Null is retained for callers whose source does not supply this metadata.
  final String? translationLanguage;
  final String? translationSourceUrl;

  Verse({
    required this.id,
    required this.arabic,
    this.translation,
    this.translationLanguage,
    this.translationSourceUrl,
  });

  factory Verse.fromJson(
    Map<String, dynamic> json, {
    String? translationLanguage,
  }) {
    return Verse(
      id: json['id'] as int,
      arabic: json['text'] as String,
      translation: json['translation'] as String?,
      translationLanguage:
          translationLanguage ?? json['translationLanguage'] as String?,
      translationSourceUrl: json['translationSourceUrl'] as String?,
    );
  }
}
