import 'package:flutter/material.dart';

import '../l10n/l10n.dart';

/// The source script keeps its own reading direction when the UI changes.
TextDirection religiousSourceDirection(String? language) =>
    switch (language?.toLowerCase().split(RegExp('[-_]')).first) {
      'ar' ||
      'ara' ||
      'arabic' ||
      'ur' ||
      'urd' ||
      'urdu' ||
      'fa' ||
      'persian' => TextDirection.rtl,
      _ => TextDirection.ltr,
    };

/// Identifies the language of an existing religious source without presenting
/// an unverified translation as Indonesian. Hidden for existing English/Arabic
/// users, and placed beside the source text rather than over Arabic-only text.
class ReligiousContentNotice extends StatelessWidget {
  final String? language;
  final Color? color;
  final Widget? child;
  final bool _englishFallback;

  const ReligiousContentNotice.english({super.key, this.color, this.child})
    : language = null,
      _englishFallback = true;

  /// Use the edition's actual metadata when available; omitted language means
  /// an untagged legacy source, not necessarily the user's selected language.
  const ReligiousContentNotice.source({
    super.key,
    this.language,
    this.color,
    this.child,
  }) : _englishFallback = false;

  @override
  Widget build(BuildContext context) {
    if (Localizations.localeOf(context).languageCode != 'id') {
      return child ?? const SizedBox.shrink();
    }
    final l10n = context.l10n;
    final text = _englishFallback
        ? l10n.contentEnglishFallback
        : l10n.contentLanguageNotice(
            _indonesianLanguageName(language) ?? l10n.contentSourceLanguage,
          );
    final notice = Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        text,
        textDirection: TextDirection.ltr,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
          height: 1.5,
        ),
      ),
    );
    return child == null
        ? notice
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [notice, child!],
          );
  }

  // These are Indonesian language names, only used inside the Indonesian-only
  // notice. Unknown API edition names are retained as source metadata.
  static String? _indonesianLanguageName(String? language) {
    final value = language?.trim();
    if (value == null || value.isEmpty) return null;
    return switch (value.toLowerCase()) {
      'en' || 'eng' || 'english' => 'Inggris',
      'ar' || 'ara' || 'arabic' => 'Arab',
      'id' || 'in' || 'ind' || 'indonesian' => 'Indonesia',
      'ur' || 'urd' || 'urdu' => 'Urdu',
      'hinglish' => 'Hinglish (Hindi–Inggris)',
      'roman urdu' => 'Urdu Latin',
      'bn' || 'ben' || 'bengali' => 'Bengali',
      'tr' || 'tur' || 'turkish' => 'Turki',
      'fr' || 'fra' || 'french' => 'Prancis',
      'ru' || 'rus' || 'russian' => 'Rusia',
      'ta' || 'tam' || 'tamil' => 'Tamil',
      _ => value,
    };
  }
}
