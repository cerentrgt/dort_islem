import 'package:dort_islem/l10n/language.dart';
import 'package:flutter/foundation.dart';

enum Level {
  kolay('Kolay', addMin: 1, addMax: 10, factorMin: 1, factorMax: 5),
  orta('Orta', addMin: 1, addMax: 50, factorMin: 1, factorMax: 10),
  zor('Zor', addMin: 10, addMax: 100, factorMin: 3, factorMax: 12);

  const Level(
    this._label, {
    required this.addMin,
    required this.addMax,
    required this.factorMin,
    required this.factorMax,
  });

  final String _label;

  String get label => _label.tr;

  /// Toplama ve çıkarmadaki sayıların aralığı.
  final int addMin;
  final int addMax;

  /// Çarpanların, bölenin ve bölümün aralığı.
  final int factorMin;
  final int factorMax;
}

/// Ana sayfada seçilen seviye, tüm testlerde geçerlidir.
final selectedLevel = ValueNotifier<Level>(Level.kolay);
