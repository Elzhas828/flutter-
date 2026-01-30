import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Тақырып провайдері / Провайдер темы
class ThemeProvider with ChangeNotifier {
  final SharedPreferences _prefs;
  
  // Кілт / Ключ
  static const String _themeModeKey = 'theme_mode';
  
  ThemeProvider(this._prefs);

  // Тақырып режимі / Режим темы
  ThemeMode get themeMode {
    final themeModeIndex = _prefs.getInt(_themeModeKey) ?? 0;
    return ThemeMode.values[themeModeIndex];
  }

  // Қараңғы тақырып белсенді ме / Активна ли тёмная тема
  bool get isDarkMode {
    return themeMode == ThemeMode.dark;
  }

  // Жүйелік тақырып белсенді ме / Активна ли системная тема
  bool get isSystemMode {
    return themeMode == ThemeMode.system;
  }

  // Тақырып режимін орнату / Установка режима темы
  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setInt(_themeModeKey, mode.index);
    notifyListeners();
  }

  // Тақырыпты ауыстыру / Переключение темы
  Future<void> toggleTheme() async {
    ThemeMode newMode;
    switch (themeMode) {
      case ThemeMode.light:
        newMode = ThemeMode.dark;
        break;
      case ThemeMode.dark:
        newMode = ThemeMode.system;
        break;
      case ThemeMode.system:
        newMode = ThemeMode.light;
        break;
    }
    await setThemeMode(newMode);
  }

  // Ашық тақырыпқа орнату / Установка светлой темы
  Future<void> setLightTheme() async {
    await setThemeMode(ThemeMode.light);
  }

  // Қараңғы тақырыпқа орнату / Установка тёмной темы
  Future<void> setDarkTheme() async {
    await setThemeMode(ThemeMode.dark);
  }

  // Жүйелік тақырыпқа орнату / Установка системной темы
  Future<void> setSystemTheme() async {
    await setThemeMode(ThemeMode.system);
  }

  // Тақырып атауы / Название темы
  String getThemeName(BuildContext context) {
    // Бұл жерде локализация қолданылады / Здесь используется локализация
    switch (themeMode) {
      case ThemeMode.light:
        return 'Ашық / Светлая';
      case ThemeMode.dark:
        return 'Қараңғы / Тёмная';
      case ThemeMode.system:
        return 'Жүйелік / Системная';
    }
  }

  // Тақырып иконкасы / Иконка темы
  IconData get themeIcon {
    switch (themeMode) {
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.system:
        return Icons.auto_mode;
    }
  }

  // Қолжетімді тақырыптар / Доступные темы
  List<Map<String, dynamic>> get availableThemes => [
    {
      'mode': ThemeMode.light,
      'name': 'Ашық / Светлая',
      'icon': Icons.light_mode,
    },
    {
      'mode': ThemeMode.dark,
      'name': 'Қараңғы / Тёмная',
      'icon': Icons.dark_mode,
    },
    {
      'mode': ThemeMode.system,
      'name': 'Жүйелік / Системная',
      'icon': Icons.auto_mode,
    },
  ];
}
