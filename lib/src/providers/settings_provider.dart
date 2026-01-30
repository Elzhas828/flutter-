import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Параметрлер провайдері / Провайдер настроек
class SettingsProvider with ChangeNotifier {
  final SharedPreferences _prefs;
  
  // Кілттер / Ключи
  static const String _languageKey = 'language';
  static const String _firstRunKey = 'first_run';
  
  SettingsProvider(this._prefs);

  // Тіл параметрі / Языковая настройка
  Locale get locale {
    final languageCode = _prefs.getString(_languageKey) ?? 'ru';
    return Locale(languageCode);
  }

  // Тілді орнату / Установка языка
  Future<void> setLanguage(String languageCode) async {
    await _prefs.setString(_languageKey, languageCode);
    notifyListeners();
  }

  // Алғашқы іске қосу / Первый запуск
  bool get isFirstRun {
    return _prefs.getBool(_firstRunKey) ?? true;
  }

  // Алғашқы іске қосуды аяқтау / Завершение первого запуска
  Future<void> completeFirstRun() async {
    await _prefs.setBool(_firstRunKey, false);
    notifyListeners();
  }

  // Параметрлерді қалпына келтіру / Сброс настроек
  Future<void> resetSettings() async {
    await _prefs.clear();
    notifyListeners();
  }

  // Қолжетімді тілдер / Доступные языки
  List<Map<String, String>> get availableLanguages => [
    {'code': 'ru', 'name': 'Русский', 'nativeName': 'Русский'},
    {'code': 'kk', 'name': 'Қазақша', 'nativeName': 'Қазақша'},
  ];

  // Ағымдағы тіл атауы / Название текущего языка
  String get currentLanguageName {
    final currentCode = locale.languageCode;
    final language = availableLanguages.firstWhere(
      (lang) => lang['code'] == currentCode,
      orElse: () => availableLanguages.first,
    );
    return language['nativeName'] ?? language['name'] ?? 'Русский';
  }

  // Тілді ауыстыру / Переключение языка
  Future<void> toggleLanguage() async {
    final currentCode = locale.languageCode;
    final newCode = currentCode == 'ru' ? 'kk' : 'ru';
    await setLanguage(newCode);
  }
}
