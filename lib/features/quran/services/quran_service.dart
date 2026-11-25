import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../models/surah.dart';
import '../models/verse.dart';
import 'alquran_api_service.dart';

class QuranService {
  final AlQuranApiService _apiService;

  QuranService({AlQuranApiService? apiService})
    : _apiService = apiService ?? AlQuranApiService();

  static Future<List<dynamic>>? _cachedQuranJson;

  /// Top-level function for compute() — must be static/top-level
  static List<dynamic> _parseJson(String jsonString) {
    return json.decode(jsonString) as List<dynamic>;
  }

  Future<List<dynamic>> _getQuranJson() =>
      _cachedQuranJson ??= _loadQuranJson();

  Future<List<dynamic>> _loadQuranJson() async {
    try {
      final raw = await rootBundle.loadString(
        'assets/quran/quran_en.json',
        cache: false,
      );
      return await compute(_parseJson, raw);
    } catch (_) {
      _cachedQuranJson = null;
      rethrow;
    }
  }

  /// Load surahs — tries API first (for current language), falls back to local JSON
  Future<List<Surah>> loadSurahs({String lang = 'en'}) async {
    // Try API for non-English or if we want fresh data
    if (lang != 'en') {
      try {
        final apiSurahs = await _apiService.getAllSurahs(lang: lang);
        if (apiSurahs.isNotEmpty) {
          return apiSurahs
              .map(
                (s) => Surah(
                  id: s.id,
                  name: s.name,
                  transliteration: s.transliteration,
                  type: s.type,
                  totalVerses: s.totalVerses,
                ),
              )
              .toList();
        }
      } catch (e) {
        debugPrint('QuranService: API surah list failed, using local: $e');
      }
    }

    // Fallback to local JSON
    return _loadLocalSurahs();
  }

  Future<List<Surah>> _loadLocalSurahs() async {
    final raw = await rootBundle.loadString('assets/quran/surah_index.json');
    return (jsonDecode(raw) as List)
        .cast<Map<String, dynamic>>()
        .map(Surah.fromJson)
        .toList();
  }

  /// Load Arabic locally if needed, but only expose a language-matched API translation.
  Future<List<Verse>> loadVerses(int surahId, {String lang = 'en'}) async {
    try {
      final apiDetail = await _apiService.getSurah(surahId, lang: lang);
      final requestedLanguage = _canonicalLanguage(lang);
      final responseLanguage = _canonicalLanguage(apiDetail?.language);
      if (apiDetail != null &&
          apiDetail.verses.isNotEmpty &&
          requestedLanguage != null &&
          responseLanguage == requestedLanguage) {
        final sourceUrl = AlQuranApiService.surahSourceUri(
          surahId,
          lang,
        ).toString();
        return apiDetail.verses
            .map(
              (v) => Verse(
                id: v.id,
                arabic: v.text,
                translation: v.translation,
                translationLanguage: responseLanguage,
                translationSourceUrl: v.translation?.trim().isNotEmpty == true
                    ? sourceUrl
                    : null,
              ),
            )
            .toList();
      }
    } catch (e) {
      debugPrint('QuranService: API verse fetch failed, using Arabic only: $e');
    }

    // The bundled file supplies Arabic; its English prose is never displayed.
    return _loadLocalVerses(surahId);
  }

  String? _canonicalLanguage(String? language) {
    final value = language?.trim().toLowerCase().replaceAll('_', '-');
    if (value == null || value.isEmpty) return null;
    const names = {
      'arabic': 'ar',
      'bengali': 'bn',
      'chinese': 'zh',
      'english': 'en',
      'french': 'fr',
      'german': 'de',
      'hindi': 'hi',
      'indonesian': 'id',
      'malay': 'ms',
      'russian': 'ru',
      'spanish': 'es',
      'turkish': 'tr',
      'urdu': 'ur',
    };
    final byName = names[value];
    if (byName != null) return byName;
    final code = value.split('-').first;
    if (code == 'in') return 'id';
    return RegExp(r'^[a-z]{2,3}$').hasMatch(code) ? code : null;
  }

  Future<List<Verse>> _loadLocalVerses(int surahId) async {
    try {
      final jsonList = await _getQuranJson();

      final surahData = jsonList.firstWhere(
        (s) => s['id'] == surahId,
        orElse: () => null,
      );

      if (surahData == null) return [];

      final List<dynamic> versesJson = surahData['verses'] as List<dynamic>;
      return versesJson
          .map(
            (json) => Verse(
              id: (json as Map<String, dynamic>)['id'] as int,
              arabic: json['text'] as String,
            ),
          )
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Get audio recitations for a surah
  Future<Map<String, AudioRecitation>> getAudioRecitations(int surahId) async {
    try {
      final detail = await _apiService.getSurah(surahId, lang: 'en');
      if (detail != null) {
        return detail.audio;
      }
    } catch (e) {
      debugPrint('QuranService: Failed to get audio: $e');
    }
    return {};
  }

  Future<Map<String, dynamic>?> getRandomVerse({String lang = 'en'}) async {
    try {
      // Use the shared cache instead of re-loading the 2.4 MB file
      final jsonList = await _getQuranJson();

      // Pick a random surah
      final random = Random();
      final randomSurahIndex = random.nextInt(jsonList.length);
      final surahData = jsonList[randomSurahIndex];

      final List<dynamic> verses = surahData['verses'] as List<dynamic>;
      if (verses.isEmpty) return null;

      // Pick a random verse from that surah
      final randomVerseIndex = random.nextInt(verses.length);
      final verseData = verses[randomVerseIndex];
      final surahId = surahData['id'] as int;
      final verseNumber = verseData['id'] as int;
      final apiDetail = await _apiService.getSurah(surahId, lang: lang);
      final requestedLanguage = _canonicalLanguage(lang);
      final responseLanguage = _canonicalLanguage(apiDetail?.language);
      final apiVerse = apiDetail?.verses
          .where((verse) => verse.id == verseNumber)
          .firstOrNull;
      final translation = requestedLanguage != null &&
              responseLanguage == requestedLanguage
          ? apiVerse?.translation
          : null;

      return {
        'surahId': surahId,
        'surahName': surahData['name'] as String,
        'surahTransliteration': surahData['transliteration'] as String,
        'verseNumber': verseNumber,
        'arabic': verseData['text'] as String,
        'translation': translation,
        'translationLanguage': translation == null ? null : responseLanguage,
        'translationSourceUrl': translation == null
            ? null
            : AlQuranApiService.surahSourceUri(surahId, lang).toString(),
      };
    } catch (e) {
      return null;
    }
  }
}
