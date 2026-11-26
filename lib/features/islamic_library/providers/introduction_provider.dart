import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/seerah_introduction.dart';

/// No launcher, chapter repository, search index or progress subscription.
/// This small independent asset is read only when the introduction is opened.
final seerahIntroductionProvider =
    FutureProvider.autoDispose<SeerahIntroduction>(
      (ref) => loadSeerahIntroduction(rootBundle),
    );

Future<SeerahIntroduction> loadSeerahIntroduction(AssetBundle bundle) async {
  final decoded = jsonDecode(
    await bundle.loadString('assets/seerah/introduction.json', cache: false),
  );
  if (decoded is! Map<String, dynamic>) {
    throw const FormatException('Invalid introduction asset');
  }
  return SeerahIntroduction.fromJson(decoded);
}
