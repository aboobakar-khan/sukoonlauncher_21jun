// Lightweight manifest metadata and development-time prepared native blocks.
// Original prose and generated study material deliberately load separately.
class BookModel {
  final String id, title, subtitle, author, language, contentVersion;
  final List<ChapterModel> chapters;
  final Map<String, String> topicAliases;
  const BookModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.author,
    required this.chapters,
    this.language = 'English',
    this.contentVersion = '',
    this.topicAliases = const {},
  });
  factory BookModel.fromJson(Map<String, dynamic> json) => BookModel(
    id: json['id'] as String? ?? '',
    title: json['title'] as String? ?? '',
    subtitle: json['subtitle'] as String? ?? '',
    author: json['author'] as String? ?? '',
    language: json['language'] == 'en'
        ? 'English'
        : json['language'] as String? ?? 'English',
    contentVersion: json['contentVersion'] as String? ?? '',
    topicAliases: (json['topicAliases'] as Map<String, dynamic>? ?? {})
        .cast<String, String>(),
    chapters: (json['chapters'] as List<dynamic>? ?? [])
        .map((c) => ChapterModel.fromJson(c as Map<String, dynamic>))
        .toList(growable: false),
  );
}

class ChapterModel {
  final String id, title, arabicTitle;
  final int number, totalTopics;
  final List<TopicModel> topics;
  final int? readingMinutes;
  ChapterModel({
    required this.id,
    required this.title,
    required this.arabicTitle,
    required this.number,
    required this.totalTopics,
    required this.topics,
    this.readingMinutes,
  });
  late final int estimatedReadingMinutes =
      readingMinutes ??
      topics
          .fold<int>(0, (sum, topic) => sum + topic.estimatedReadingMinutes)
          .clamp(1, 100000);
  bool get hasContent => topics.any((topic) => topic.available);
  factory ChapterModel.fromJson(Map<String, dynamic> json) => ChapterModel(
    id: json['id'] as String? ?? '',
    title: json['title'] as String? ?? '',
    arabicTitle: json['arabicTitle'] as String? ?? '',
    number: json['number'] as int? ?? 0,
    totalTopics: json['totalTopics'] as int? ?? 0,
    readingMinutes: json['readingMinutes'] as int?,
    topics: (json['topics'] as List<dynamic>? ?? [])
        .map((t) => TopicModel.fromJson(t as Map<String, dynamic>))
        .toList(growable: false),
  );
}

class TopicModel {
  final String id, title, topicSummary, contentAsset, studyAsset, contentHash;
  final int number, sourceTopicId, wordCount;
  final int? readingMinutes;
  final bool available, studyAvailable;
  final List<ParagraphModel> paragraphs;
  final List<String> keyPoints;
  final List<QuizQuestion> quiz;
  const TopicModel({
    required this.id,
    required this.title,
    required this.number,
    required this.topicSummary,
    required this.paragraphs,
    required this.keyPoints,
    required this.quiz,
    this.contentAsset = '',
    this.studyAsset = '',
    this.contentHash = '',
    this.sourceTopicId = 0,
    this.wordCount = 0,
    this.readingMinutes,
    this.available = true,
    this.studyAvailable = true,
  });
  bool get hasStudyAids =>
      (studyAvailable && studyAsset.isNotEmpty) ||
      topicSummary.isNotEmpty ||
      keyPoints.isNotEmpty ||
      quiz.isNotEmpty;
  int get estimatedReadingMinutes =>
      readingMinutes ??
      ((wordCount > 0
                  ? wordCount
                  : paragraphs.fold<int>(
                      0,
                      (sum, p) => sum + p.text.split(RegExp(r'\s+')).length,
                    )) /
              200)
          .ceil()
          .clamp(1, 100000);
  TopicModel withContent(TopicModel loaded) => TopicModel(
    id: id,
    title: title,
    number: number,
    contentAsset: contentAsset,
    studyAsset: studyAsset,
    contentHash: contentHash,
    sourceTopicId: sourceTopicId,
    wordCount: wordCount,
    readingMinutes: readingMinutes,
    available: available,
    studyAvailable: studyAvailable,
    paragraphs: loaded.paragraphs,
    topicSummary: loaded.topicSummary,
    keyPoints: loaded.keyPoints,
    quiz: loaded.quiz,
  );
  factory TopicModel.fromJson(Map<String, dynamic> json) => TopicModel(
    id: json['id'] as String? ?? json['topicId'] as String? ?? '',
    title: json['title'] as String? ?? '',
    number: json['number'] as int? ?? 0,
    topicSummary:
        json['topicSummary'] as String? ?? json['summary'] as String? ?? '',
    contentAsset: json['contentAsset'] as String? ?? '',
    studyAsset: json['studyAsset'] as String? ?? '',
    contentHash:
        json['contentHash'] as String? ?? json['sourceHash'] as String? ?? '',
    sourceTopicId: json['sourceTopicId'] is int
        ? json['sourceTopicId'] as int
        : 0,
    wordCount: json['wordCount'] as int? ?? 0,
    readingMinutes: json['readingMinutes'] as int?,
    available: json['available'] as bool? ?? true,
    studyAvailable: json['studyAvailable'] as bool? ?? true,
    paragraphs: ((json['paragraphs'] ?? json['blocks']) as List<dynamic>? ?? [])
        .map((p) => ParagraphModel.fromJson(p as Map<String, dynamic>))
        .toList(growable: false),
    keyPoints:
        ((json['keyPoints'] ?? json['keyLearnings']) as List<dynamic>? ?? [])
            .cast<String>(),
    quiz: ((json['quiz'] ?? json['questions']) as List<dynamic>? ?? [])
        .map((q) => QuizQuestion.fromJson(q as Map<String, dynamic>))
        .toList(growable: false),
  );
}

class ParagraphModel {
  final String id, text, type;
  final int level;
  final List<InlineTextModel> spans;
  final Map<String, dynamic>? list;
  const ParagraphModel({
    required this.id,
    required this.text,
    this.type = 'paragraph',
    this.level = 2,
    this.spans = const [],
    this.list,
  });
  factory ParagraphModel.fromJson(Map<String, dynamic> json) => ParagraphModel(
    id: json['id'] as String? ?? '',
    text: json['text'] as String? ?? '',
    type: json['type'] as String? ?? 'paragraph',
    level: json['level'] as int? ?? 2,
    list: json['list'] as Map<String, dynamic>?,
    spans: (json['spans'] as List<dynamic>? ?? [])
        .map((s) => InlineTextModel.fromJson(s as Map<String, dynamic>))
        .toList(growable: false),
  );
}

class InlineTextModel {
  final String text;
  final bool bold, italic, superscript;
  const InlineTextModel({
    required this.text,
    this.bold = false,
    this.italic = false,
    this.superscript = false,
  });
  factory InlineTextModel.fromJson(Map<String, dynamic> json) =>
      InlineTextModel(
        text: json['text'] as String? ?? '',
        bold: json['bold'] as bool? ?? false,
        italic: json['italic'] as bool? ?? false,
        superscript: json['superscript'] as bool? ?? false,
      );
}

class QuizQuestion {
  final String id, question, answer, explanation, sourceParagraphId;
  final List<String> options;
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.answer,
    this.explanation = '',
    this.sourceParagraphId = '',
  });
  factory QuizQuestion.fromJson(Map<String, dynamic> json) {
    final options = (json['options'] as List<dynamic>? ?? []).cast<String>();
    final index = json['correctIndex'] as int?;
    return QuizQuestion(
      id: json['id'] as String? ?? '',
      question: json['question'] as String? ?? '',
      options: options,
      answer:
          json['answer'] as String? ??
          (index != null && index >= 0 && index < options.length
              ? options[index]
              : ''),
      explanation: json['explanation'] as String? ?? '',
      sourceParagraphId: json['sourceParagraphId'] as String? ?? '',
    );
  }
}
