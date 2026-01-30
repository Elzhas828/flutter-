import 'package:flutter/material.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_kk.dart';

// Локализация делегаты / Делегат локализации
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  // Қолдау көрсетілетін тілдер / Поддерживаемые языки
  static const List<Locale> supportedLocales = [
    Locale('ru', ''), // Русский
    Locale('kk', ''), // Қазақша
  ];

  // Негізгі мәтіндер / Основные тексты
  String get appTitle => _getLocalizedString('appTitle');
  String get loading => _getLocalizedString('loading');
  String get error => _getLocalizedString('error');
  String get success => _getLocalizedString('success');
  String get cancel => _getLocalizedString('cancel');
  String get save => _getLocalizedString('save');
  String get delete => _getLocalizedString('delete');
  String get edit => _getLocalizedString('edit');
  String get add => _getLocalizedString('add');
  String get ok => _getLocalizedString('ok');
  String get yes => _getLocalizedString('yes');
  String get no => _getLocalizedString('no');

  // Навигация / Навигация
  String get home => _getLocalizedString('home');
  String get settings => _getLocalizedString('settings');
  String get results => _getLocalizedString('results');
  String get importExport => _getLocalizedString('importExport');

  // Курстар / Курсы
  String get courses => _getLocalizedString('courses');
  String get addCourse => _getLocalizedString('addCourse');
  String get editCourse => _getLocalizedString('editCourse');
  String get deleteCourse => _getLocalizedString('deleteCourse');
  String get courseName => _getLocalizedString('courseName');
  String get credits => _getLocalizedString('credits');
  String get grade => _getLocalizedString('grade');
  String get semester => _getLocalizedString('semester');
  String get noCourses => _getLocalizedString('noCourses');
  String get courseAdded => _getLocalizedString('courseAdded');
  String get courseUpdated => _getLocalizedString('courseUpdated');
  String get courseDeleted => _getLocalizedString('courseDeleted');

  // GPA
  String get gpa => _getLocalizedString('gpa');
  String get currentGPA => _getLocalizedString('currentGPA');
  String get overallGPA => _getLocalizedString('overallGPA');
  String get calculateGPA => _getLocalizedString('calculateGPA');

  // Параметрлер / Настройки
  String get language => _getLocalizedString('language');
  String get theme => _getLocalizedString('theme');
  String get lightTheme => _getLocalizedString('lightTheme');
  String get darkTheme => _getLocalizedString('darkTheme');
  String get systemTheme => _getLocalizedString('systemTheme');

  // Импорт/Экспорт
  String get import => _getLocalizedString('import');
  String get export => _getLocalizedString('export');
  String get backup => _getLocalizedString('backup');
  String get dataExported => _getLocalizedString('dataExported');
  String get dataImported => _getLocalizedString('dataImported');

  // Статистика / Статистика
  String get statistics => _getLocalizedString('statistics');
  String get totalCourses => _getLocalizedString('totalCourses');
  String get totalCredits => _getLocalizedString('totalCredits');
  String get totalSemesters => _getLocalizedString('totalSemesters');

  // Қате хабарламалары / Сообщения об ошибках
  String get errorOccurred => _getLocalizedString('errorOccurred');
  String get networkError => _getLocalizedString('networkError');
  String get databaseError => _getLocalizedString('databaseError');
  String get fileError => _getLocalizedString('fileError');

  // Растау хабарламалары / Сообщения подтверждения
  String get confirmDelete => _getLocalizedString('confirmDelete');
  String get confirmDeleteAll => _getLocalizedString('confirmDeleteAll');
  String get actionCannotBeUndone => _getLocalizedString('actionCannotBeUndone');

  // Локализацияланған мәтінді алу / Получение локализованного текста
  String _getLocalizedString(String key) {
    switch (locale.languageCode) {
      case 'kk':
        return AppLocalizationsKk.strings[key] ?? AppLocalizationsRu.strings[key] ?? key;
      case 'ru':
      default:
        return AppLocalizationsRu.strings[key] ?? key;
    }
  }
}

// Локализация делегаты / Делегат локализации
class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['ru', 'kk'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) {
    return false;
  }
}
