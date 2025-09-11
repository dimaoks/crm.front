import 'package:shared_preferences/shared_preferences.dart';

/// Сервіс для роботи з localStorage у Flutter Web
/// Використовує shared_preferences під капотом
abstract class LocalStorageService {
  /// Зберегти значення за ключем
  Future<void> setString(String key, String value);

  /// Отримати значення за ключем
  Future<String?> getString(String key);

  /// Видалити значення за ключем
  Future<void> remove(String key);

  /// Очистити всі дані
  Future<void> clear();

  /// Перевірити чи існує ключ
  Future<bool> containsKey(String key);
}

class LocalStorageServiceImpl implements LocalStorageService {
  SharedPreferences? _prefs;

  /// Ініціалізація SharedPreferences
  Future<void> _init() async {
    if (_prefs == null) {
      SharedPreferences.setPrefix('');
    }
    _prefs ??= await SharedPreferences.getInstance();
  }

  @override
  Future<void> setString(String key, String value) async {
    await _init();
    await _prefs!.setString(key, value);
  }

  @override
  Future<String?> getString(String key) async {
    await _init();
    return _prefs!.getString(key);
  }

  @override
  Future<void> remove(String key) async {
    await _init();
    await _prefs!.remove(key);
  }

  @override
  Future<void> clear() async {
    await _init();
    await _prefs!.clear();
  }

  @override
  Future<bool> containsKey(String key) async {
    await _init();
    return _prefs!.containsKey(key);
  }
}
