// Қосымша константалары / Константы приложения

class AppConstants {
  // Қосымша ақпараты / Информация о приложении
  static const String appName = 'GPA Calculator';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'GPA есептейтін мобильді қосымша / Мобильное приложение для расчёта GPA';
  
  // Дерекқор / База данных
  static const String databaseName = 'gpa_calculator.db';
  static const int databaseVersion = 1;
  
  // Кестелер / Таблицы
  static const String coursesTable = 'courses';
  
  // Параметрлер кілттері / Ключи настроек
  static const String languageKey = 'language';
  static const String themeModeKey = 'theme_mode';
  static const String firstRunKey = 'first_run';
  
  // Тілдер / Языки
  static const String russianLanguageCode = 'ru';
  static const String kazakhLanguageCode = 'kk';
  
  // GPA шектері / Пределы GPA
  static const double minGPA = 0.0;
  static const double maxGPA = 4.0;
  
  // Кредиттер шектері / Пределы кредитов
  static const int minCredits = 1;
  static const int maxCredits = 10;
  
  // Файл форматтары / Форматы файлов
  static const String jsonExtension = '.json';
  static const String csvExtension = '.csv';
  
  // Экспорт файл атаулары / Названия файлов экспорта
  static const String exportFilePrefix = 'gpa_export_';
  static const String backupFilePrefix = 'gpa_backup_';
  
  // Анимация ұзақтығы / Длительность анимации
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 400);
  static const Duration longAnimationDuration = Duration(milliseconds: 600);
  
  // Splash screen ұзақтығы / Длительность splash screen
  static const Duration splashScreenDuration = Duration(milliseconds: 2000);
  
  // Қате хабарламалары / Сообщения об ошибках
  static const Map<String, Map<String, String>> errorMessages = {
    'database_error': {
      'ru': 'Ошибка базы данных',
      'kk': 'Дерекқор қатесі',
    },
    'network_error': {
      'ru': 'Ошибка сети',
      'kk': 'Желі қатесі',
    },
    'file_error': {
      'ru': 'Ошибка файла',
      'kk': 'Файл қатесі',
    },
    'validation_error': {
      'ru': 'Ошибка валидации',
      'kk': 'Тексеру қатесі',
    },
  };
  
  // Сәтті хабарламалар / Сообщения об успехе
  static const Map<String, Map<String, String>> successMessages = {
    'course_added': {
      'ru': 'Курс успешно добавлен',
      'kk': 'Курс сәтті қосылды',
    },
    'course_updated': {
      'ru': 'Курс успешно обновлён',
      'kk': 'Курс сәтті жаңартылды',
    },
    'course_deleted': {
      'ru': 'Курс успешно удалён',
      'kk': 'Курс сәтті жойылды',
    },
    'data_exported': {
      'ru': 'Данные успешно экспортированы',
      'kk': 'Деректер сәтті экспортталды',
    },
    'data_imported': {
      'ru': 'Данные успешно импортированы',
      'kk': 'Деректер сәтті импортталды',
    },
  };
  
  // Растау хабарламалары / Сообщения подтверждения
  static const Map<String, Map<String, String>> confirmationMessages = {
    'delete_course': {
      'ru': 'Удалить этот курс?',
      'kk': 'Бұл курсты жою керек пе?',
    },
    'delete_all_data': {
      'ru': 'Удалить все данные?',
      'kk': 'Барлық деректерді жою керек пе?',
    },
    'import_data': {
      'ru': 'Импортировать данные?',
      'kk': 'Деректерді импорттау керек пе?',
    },
  };
  
  // Батырма мәтіндері / Тексты кнопок
  static const Map<String, Map<String, String>> buttonTexts = {
    'save': {
      'ru': 'Сохранить',
      'kk': 'Сақтау',
    },
    'cancel': {
      'ru': 'Отмена',
      'kk': 'Болдырмау',
    },
    'delete': {
      'ru': 'Удалить',
      'kk': 'Жою',
    },
    'edit': {
      'ru': 'Изменить',
      'kk': 'Өңдеу',
    },
    'add': {
      'ru': 'Добавить',
      'kk': 'Қосу',
    },
    'export': {
      'ru': 'Экспорт',
      'kk': 'Экспорт',
    },
    'import': {
      'ru': 'Импорт',
      'kk': 'Импорт',
    },
  };
  
  // Семестр үлгілері / Шаблоны семестров
  static List<String> getSemesterTemplates(int year) {
    return [
      '$year/${year + 1} Күз / Осень',
      '$year/${year + 1} Көктем / Весна',
      '$year Жаз / Лето',
    ];
  }
  
  // Ағымдағы семестрді алу / Получение текущего семестра
  static String getCurrentSemester() {
    final now = DateTime.now();
    final year = now.year;
    final month = now.month;
    
    if (month >= 9 || month <= 1) {
      return '$year/${year + 1} Күз / Осень';
    } else if (month >= 2 && month <= 6) {
      return '$year/${year + 1} Көктем / Весна';
    } else {
      return '$year Жаз / Лето';
    }
  }
  
  // Хабарламаны тілге сәйкес алу / Получение сообщения в соответствии с языком
  static String getMessage(
    Map<String, Map<String, String>> messages,
    String key,
    String languageCode,
  ) {
    return messages[key]?[languageCode] ?? messages[key]?['ru'] ?? key;
  }
}
