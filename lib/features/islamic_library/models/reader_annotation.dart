import 'package:flutter/widgets.dart' show StringCharacters, TextRange;

enum AnnotationHighlightColor { yellow, green, blue, pink, orange }

/// Source languages stay independent of the app's interface language.
String normalizeAnnotationLanguage(String language) {
  switch (language.trim().toLowerCase()) {
    case 'en':
    case 'english':
      return 'en';
    case 'hi':
    case 'hinglish':
      return 'hi';
    default:
      throw ArgumentError.value(
        language,
        'language',
        'Unsupported source language',
      );
  }
}

Set<int> _graphemeBoundaries(String text) {
  final boundaries = <int>{0};
  var offset = 0;
  for (final grapheme in text.characters) {
    offset += grapheme.length;
    boundaries.add(offset);
  }
  return boundaries;
}

/// A source selection, anchored with UTF-16 offsets and its exact source quote.
/// User-authored annotations never modify the source paragraph.
class ReaderAnnotationSelection {
  final String language, topicId, paragraphId, quote;
  final String? sourceHash;
  final int start, end;

  const ReaderAnnotationSelection._({
    required this.language,
    required this.topicId,
    required this.paragraphId,
    required this.start,
    required this.end,
    required this.quote,
    this.sourceHash,
  });

  factory ReaderAnnotationSelection.fromParagraph({
    required String language,
    required String topicId,
    required String paragraphId,
    required String text,
    required int start,
    required int end,
    String? sourceHash,
  }) {
    if (topicId.isEmpty ||
        paragraphId.isEmpty ||
        start < 0 ||
        end > text.length ||
        start >= end) {
      throw ArgumentError(
        'A nonempty source range and stable paragraph identity are required',
      );
    }
    final boundaries = _graphemeBoundaries(text);
    final safeStart = boundaries.lastWhere((offset) => offset <= start);
    final safeEnd = boundaries.firstWhere((offset) => offset >= end);
    return ReaderAnnotationSelection._(
      language: normalizeAnnotationLanguage(language),
      topicId: topicId,
      paragraphId: paragraphId,
      start: safeStart,
      end: safeEnd,
      quote: text.substring(safeStart, safeEnd),
      sourceHash: sourceHash,
    );
  }
}

class ReaderAnnotation {
  final String id, language, topicId, paragraphId, quote, note;
  final String? sourceHash;
  final int start, end;
  final AnnotationHighlightColor? highlightColor;
  final DateTime createdAt, updatedAt;

  const ReaderAnnotation({
    required this.id,
    required this.language,
    required this.topicId,
    required this.paragraphId,
    required this.start,
    required this.end,
    required this.quote,
    required this.createdAt,
    required this.updatedAt,
    this.sourceHash,
    this.highlightColor,
    this.note = '',
  });

  bool get hasNote => note.trim().isNotEmpty;
  bool get hasHighlight => highlightColor != null;
  bool get isEmpty => !hasHighlight && !hasNote;

  /// Returns null when the source no longer identifies one safe exact range.
  /// An unchanged offset is authoritative, even if its quote occurs elsewhere.
  /// If it moved, relocation requires exactly one occurrence in this paragraph.
  TextRange? resolveRange(String paragraphText) {
    if (quote.isEmpty) return null;
    final boundaries = _graphemeBoundaries(paragraphText);
    if (start >= 0 &&
        end <= paragraphText.length &&
        start < end &&
        boundaries.contains(start) &&
        boundaries.contains(end) &&
        paragraphText.substring(start, end) == quote) {
      return TextRange(start: start, end: end);
    }
    final relocated = paragraphText.indexOf(quote);
    if (relocated < 0 ||
        paragraphText.indexOf(quote, relocated + 1) >= 0 ||
        !boundaries.contains(relocated) ||
        !boundaries.contains(relocated + quote.length)) {
      return null;
    }
    return TextRange(start: relocated, end: relocated + quote.length);
  }

  ReaderAnnotation copyWith({
    int? start,
    int? end,
    String? quote,
    String? sourceHash,
    AnnotationHighlightColor? highlightColor,
    bool clearHighlight = false,
    String? note,
    DateTime? updatedAt,
  }) => ReaderAnnotation(
    id: id,
    language: language,
    topicId: topicId,
    paragraphId: paragraphId,
    start: start ?? this.start,
    end: end ?? this.end,
    quote: quote ?? this.quote,
    sourceHash: sourceHash ?? this.sourceHash,
    highlightColor: clearHighlight
        ? null
        : highlightColor ?? this.highlightColor,
    note: note ?? this.note,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );

  Map<String, Object?> toJson() => {
    'id': id,
    'language': language,
    'topicId': topicId,
    'paragraphId': paragraphId,
    'start': start,
    'end': end,
    'quote': quote,
    if (sourceHash != null) 'sourceHash': sourceHash,
    if (highlightColor != null) 'highlightColor': highlightColor!.name,
    'note': note,
    'createdAt': createdAt.toUtc().toIso8601String(),
    'updatedAt': updatedAt.toUtc().toIso8601String(),
  };

  factory ReaderAnnotation.fromJson(Map<String, dynamic> json) {
    final colorName = json['highlightColor'];
    final color = colorName == null
        ? null
        : AnnotationHighlightColor.values
              .where((value) => value.name == colorName)
              .firstOrNull;
    final annotation = ReaderAnnotation(
      id: json['id'] as String,
      language: normalizeAnnotationLanguage(json['language'] as String),
      topicId: json['topicId'] as String,
      paragraphId: json['paragraphId'] as String,
      start: json['start'] as int,
      end: json['end'] as int,
      quote: json['quote'] as String,
      sourceHash: json['sourceHash'] as String?,
      highlightColor: color,
      note: json['note'] as String? ?? '',
      createdAt: DateTime.parse(json['createdAt'] as String).toUtc(),
      updatedAt: DateTime.parse(json['updatedAt'] as String).toUtc(),
    );
    if (annotation.id.isEmpty ||
        annotation.topicId.isEmpty ||
        annotation.paragraphId.isEmpty ||
        annotation.start < 0 ||
        annotation.end <= annotation.start ||
        annotation.end - annotation.start != annotation.quote.length ||
        annotation.quote.isEmpty ||
        annotation.isEmpty ||
        (colorName != null && color == null)) {
      throw const FormatException('Invalid saved reading annotation');
    }
    return annotation;
  }
}
