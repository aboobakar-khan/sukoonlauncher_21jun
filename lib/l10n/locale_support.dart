/// BCP 47 language tags are case-insensitive. Android historically used `in`
/// for Indonesian; Dart and persisted app preferences use canonical `id`.
String canonicalLanguageCode(String tag) {
  final language = tag
      .trim()
      .replaceAll('_', '-')
      .split('-')
      .first
      .toLowerCase();
  return language == 'in' ? 'id' : language;
}
