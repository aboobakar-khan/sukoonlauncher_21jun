import 'dart:convert';
import 'package:flutter/foundation.dart' show compute;
import 'package:flutter/services.dart';

// ── Wisdom model ──────────────────────────────────────────────────────────────

class WisdomDetail {
  final String biography;
  final String context;
  final String lesson;
  final String deedOrReward;
  final String relatedAyah;

  const WisdomDetail({
    required this.biography,
    required this.context,
    required this.lesson,
    required this.deedOrReward,
    required this.relatedAyah,
  });

  factory WisdomDetail.fromJson(Map<String, dynamic> j) => WisdomDetail(
        biography:    j['biography']      ?? '',
        context:      j['context']        ?? '',
        lesson:       j['lesson']         ?? '',
        deedOrReward: j['deed_or_reward'] ?? '',
        relatedAyah:  j['related_ayah']   ?? '',
      );
}

class WisdomEntry {
  final int id;
  final int day;
  final String wisdom;
  final String sourceType;
  final String attributedTo;
  final String knownAs;
  final String? hadithReference;
  final String category;
  final WisdomDetail detail;

  const WisdomEntry({
    required this.id,
    required this.day,
    required this.wisdom,
    required this.sourceType,
    required this.attributedTo,
    required this.knownAs,
    this.hadithReference,
    required this.category,
    required this.detail,
  });

  factory WisdomEntry.fromJson(Map<String, dynamic> j) => WisdomEntry(
        id:              j['id']              as int,
        day:             j['day']             as int,
        wisdom:          j['wisdom']          as String,
        sourceType:      j['source_type']     as String,
        attributedTo:    j['attributed_to']   as String,
        knownAs:         j['known_as']        as String,
        hadithReference: j['hadith_reference'] as String?,
        category:        j['category']        as String,
        detail:          WisdomDetail.fromJson(j['detail'] as Map<String, dynamic>),
      );
}

// ── Wisdom Service ────────────────────────────────────────────────────────────

class WisdomService {
  static DateTime? _cachedDate;
  static Future<WisdomEntry>? _entry;

  static Future<WisdomEntry> todaysWisdom() {
    final now = DateTime.now();
    final date = DateTime.utc(now.year, now.month, now.day);
    if (date != _cachedDate || _entry == null) {
      _cachedDate = date;
      _entry = _loadDay(date);
    }
    return _entry!;
  }

  static Future<WisdomEntry> _loadDay(DateTime date) async {
    try {
      final day = date.difference(DateTime.utc(date.year)).inDays;
      final raw = await rootBundle.loadString('assets/wisdom.json', cache: false);
      return await compute(_selectEntry, (raw, day));
    } catch (_) {
      if (_cachedDate == date) _entry = null;
      rethrow;
    }
  }

  static WisdomEntry _selectEntry((String, int) input) {
    final (raw, day) = input;
    final entries = jsonDecode(raw) as List;
    return WisdomEntry.fromJson(entries[day % entries.length] as Map<String, dynamic>);
  }
}
