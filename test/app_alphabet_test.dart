import 'package:flutter_test/flutter_test.dart';
import 'package:sukoon_launcher/utils/app_alphabet.dart';

void main() {
  test('Arabic drawer index matches normalized search variants', () {
    for (final name in ['أذكار', 'إسلام', 'آيات', 'ٱلقرآن', 'اَلْقُرْآن']) {
      expect(AppAlphabet.letter(name), 'ا', reason: name);
    }
    expect(AppAlphabet.letter('  \u200fالقرآن'), 'ا');
    expect(AppAlphabet.letter('وِردي'), 'و');
    expect(AppAlphabet.letter('يَوْمِيّ'), 'ي');
    expect(AppAlphabet.letter('ءامن'), 'ء');
  });

  test('numbers and punctuation remain reachable in miscellaneous group', () {
    for (final name in ['', '   ', '123', '١٢٣', '۱۲۳', '📖 القرآن', '-App']) {
      expect(AppAlphabet.letter(name), '#', reason: name);
    }
    expect(AppAlphabet.letter(' app'), 'A');
    expect(AppAlphabet.letter('Zoom'), 'Z');
  });

  test('Arabic and English group order matches locale and keeps hash last', () {
    const present = ['ي', '#', 'A', 'ا', 'Z', 'ب'];
    expect(AppAlphabet.ordered(present, arabicFirst: true), [
      'ا',
      'ب',
      'ي',
      'A',
      'Z',
      '#',
    ]);
    expect(AppAlphabet.ordered(present, arabicFirst: false), [
      'A',
      'Z',
      'ا',
      'ب',
      'ي',
      '#',
    ]);
    expect(AppAlphabet.sidebar(present, arabicFirst: true), [
      'ا',
      'ب',
      'ي',
      'A',
      'Z',
      '#',
    ]);
  });

  test('single script catalogs retain their familiar complete alphabet', () {
    expect(AppAlphabet.sidebar(['ا'], arabicFirst: true), [
      ...AppAlphabet.arabic,
      '#',
    ]);
    expect(AppAlphabet.sidebar(['A'], arabicFirst: false), [
      ...AppAlphabet.latin,
      '#',
    ]);
  });
}
