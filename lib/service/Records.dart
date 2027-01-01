import 'package:dort_islem/service/Level.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 10/10 üç, en az %80 iki, en az %50 bir yıldız.
int starsFor(int score, int total) {
  if (total == 0) return 0;
  if (score == total) return 3;
  if (score >= total * 0.8) return 2;
  if (score >= total * 0.5) return 1;
  return 0;
}

/// Her test ve seviye için en iyi skoru ve seçilen seviyeyi cihazda saklar.
class Records extends ChangeNotifier {
  static const _levelKey = 'level';

  SharedPreferences? _prefs;
  final _best = <String, int>{};

  String _key(String quizId, Level level) => 'best_${quizId}_${level.name}';

  /// Depolama açılamazsa uygulama kayıtsız çalışmaya devam eder.
  Future<void> load() async {
    _best.clear();
    try {
      final prefs = _prefs = await SharedPreferences.getInstance();
      for (final key in prefs.getKeys().where((k) => k.startsWith('best_'))) {
        _best[key] = prefs.getInt(key) ?? 0;
      }
      final saved = prefs.getString(_levelKey);
      selectedLevel.value = Level.values
          .firstWhere((l) => l.name == saved, orElse: () => Level.kolay);
    } catch (error) {
      debugPrint('Kayıtlar okunamadı: $error');
    }
    selectedLevel.removeListener(_saveLevel);
    selectedLevel.addListener(_saveLevel);
    notifyListeners();
  }

  int best(String quizId, Level level) => _best[_key(quizId, level)] ?? 0;

  /// Skor eskisinden iyiyse saklar ve true döner.
  bool submit(String quizId, Level level, int score) {
    if (score <= best(quizId, level)) return false;
    final key = _key(quizId, level);
    _best[key] = score;
    _write((prefs) => prefs.setInt(key, score));
    notifyListeners();
    return true;
  }

  void _saveLevel() =>
      _write((prefs) => prefs.setString(_levelKey, selectedLevel.value.name));

  Future<void> _write(Future<bool> Function(SharedPreferences) action) async {
    final prefs = _prefs;
    if (prefs == null) return;
    try {
      await action(prefs);
    } catch (error) {
      debugPrint('Kayıt yazılamadı: $error');
    }
  }
}

final records = Records();
