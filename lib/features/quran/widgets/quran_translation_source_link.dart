import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class QuranTranslationSourceLink extends StatelessWidget {
  const QuranTranslationSourceLink({super.key, this.sourceUrl, this.color});

  final String? sourceUrl;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final source = sourceUrl;
    if (source == null || source.isEmpty) return const SizedBox.shrink();

    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: TextButton.icon(
        onPressed: () => launchUrl(
          Uri.parse(source),
          mode: LaunchMode.externalApplication,
        ),
        icon: const Icon(Icons.open_in_new_rounded, size: 13),
        label: const Text('AlQuran API'),
        style: TextButton.styleFrom(
          foregroundColor: color,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
        ),
      ),
    );
  }
}
