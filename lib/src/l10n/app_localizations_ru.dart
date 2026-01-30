// Русская локализация / Орыс тіліндегі локализация

class AppLocalizationsRu {
  static const Map<String, String> strings = {
    // Негізгі / Основные
    'appTitle': 'GPA Калькулятор',
    'loading': 'Загрузка...',
    'error': 'Ошибка',
    'success': 'Успешно',
    'cancel': 'Отмена',
    'save': 'Сохранить',
    'delete': 'Удалить',
    'edit': 'Изменить',
    'add': 'Добавить',
    'ok': 'ОК',
    'yes': 'Да',
    'no': 'Нет',

    // Навигация
    'home': 'Главная',
    'settings': 'Настройки',
    'results': 'Результаты',
    'importExport': 'Импорт/Экспорт',

    // Курсы
    'courses': 'Курсы',
    'addCourse': 'Добавить курс',
    'editCourse': 'Редактировать курс',
    'deleteCourse': 'Удалить курс',
    'courseName': 'Название курса',
    'credits': 'Кредиты',
    'grade': 'Оценка',
    'semester': 'Семестр',
    'noCourses': 'Курсы ещё не добавлены',
    'courseAdded': 'Курс успешно добавлен',
    'courseUpdated': 'Курс успешно обновлён',
    'courseDeleted': 'Курс успешно удалён',

    // GPA
    'gpa': 'GPA',
    'currentGPA': 'Текущий GPA',
    'overallGPA': 'Общий GPA',
    'calculateGPA': 'Расчёт GPA',

    // Настройки
    'language': 'Язык',
    'theme': 'Тема',
    'lightTheme': 'Светлая',
    'darkTheme': 'Тёмная',
    'systemTheme': 'Системная',
    'languageSettings': 'Языковые настройки',
    'themeSettings': 'Настройки темы',
    'dataSettings': 'Настройки данных',
    'aboutApp': 'О приложении',
    'appLanguage': 'Язык приложения',
    'selectLanguage': 'Выберите язык',
    'deleteAllData': 'Удалить все данные',
    'allDataWillBeDeleted': 'Все курсы и данные будут удалены',
    'version': 'Версия',
    'technologies': 'Технологии',

    // Импорт/Экспорт
    'import': 'Импорт',
    'export': 'Экспорт',
    'backup': 'Резервная копия',
    'dataExported': 'Данные успешно экспортированы',
    'dataImported': 'Данные успешно импортированы',
    'exportData': 'Экспорт данных',
    'importData': 'Импорт данных',
    'createBackup': 'Создать резервную копию',
    'saveAllCoursesToFile': 'Сохраните все курсы и данные в файл',
    'loadCoursesFromFile': 'Загрузите курсы из JSON файла',
    'createFullBackup': 'Создайте полную резервную копию, включающую все данные и статистику',
    'selectFile': 'Выбрать файл',
    'exportJSON': 'Экспорт JSON',
    'exportCSV': 'Экспорт CSV',
    'importantInfo': 'Важная информация',
    'jsonFileInfo': '• JSON файлы сохраняют все данные курсов\n• CSV файлы экспортируются в табличном формате\n• При импорте существующие данные сохраняются\n• Резервная копия также включает статистику',

    // Статистика
    'statistics': 'Статистика',
    'totalCourses': 'Всего курсов',
    'totalCredits': 'Всего кредитов',
    'totalSemesters': 'Семестров',
    'overallStatistics': 'Общая статистика',
    'semesterStatistics': 'По семестрам',
    'gradeDistribution': 'Распределение оценок',
    'progress': 'Прогресс',
    'noResults': 'Нет результатов',
    'addCoursesToSeeResults': 'Добавьте курсы, чтобы увидеть результаты',
    'currentProgress': 'Текущий прогресс',
    'overallProgress': 'Общий прогресс',
    'currentCredits': 'Текущие кредиты',
    'allSemesters': 'Все семестры',

    // Ошибки
    'errorOccurred': 'Произошла ошибка',
    'networkError': 'Ошибка сети',
    'databaseError': 'Ошибка базы данных',
    'fileError': 'Ошибка файла',
    'exportError': 'Ошибка при экспорте',
    'importError': 'Ошибка при импорте',
    'backupError': 'Ошибка при создании резервной копии',
    'loadingError': 'Ошибка при загрузке курсов',
    'savingError': 'Ошибка при сохранении',
    'deletingError': 'Ошибка при удалении',
    'retry': 'Повторить',

    // Подтверждения
    'confirmDelete': 'Удалить этот курс?',
    'confirmDeleteAll': 'Удалить все данные?',
    'actionCannotBeUndone': 'Это действие нельзя отменить',
    'deleteConfirmation': 'Удаление данных',
    'continueQuestion': 'Продолжить?',

    // Валидация
    'fieldRequired': 'Это поле обязательно',
    'invalidFormat': 'Неверный формат',
    'courseNameRequired': 'Название курса обязательно',
    'creditsRequired': 'Количество кредитов обязательно',
    'gradeRequired': 'Оценка обязательна',
    'semesterRequired': 'Семестр обязателен',
    'selectGrade': 'Выберите оценку',
    'courseNameTooShort': 'Название курса должно содержать минимум 2 символа',
    'courseNameTooLong': 'Название курса не должно превышать 100 символов',
    'invalidCredits': 'Количество кредитов должно быть от 1 до 10',
    'semesterTooShort': 'Семестр должен содержать минимум 3 символа',

    // Примеры
    'exampleCourseName': 'Например: Математика',
    'exampleCredits': 'Например: 3',
    'exampleSemester': 'Например: 2024/2025 Осень',

    // Оценки
    'excellent': 'Отлично',
    'good': 'Хорошо',
    'satisfactory': 'Удовлетворительно',
    'unsatisfactory': 'Неудовлетворительно',
    'gradeScale': 'Шкала оценок',
    'points': 'Баллы',

    // Splash Screen
    'gpaCalculatorApp': 'Мобильное приложение для расчёта GPA',

    // Разное
    'noFileSelected': 'Файл не выбран',
    'invalidFileFormat': 'Неверный формат файла',
    'fileNotFound': 'Файл не найден',
    'backupCreated': 'Резервная копия успешно создана',
    'dataCleared': 'Все данные удалены',
    'refreshing': 'Обновление...',
    'firstCourse': 'Нажмите кнопку + чтобы добавить первый курс',
    'coursesCount': 'курсов',
    'creditsCount': 'кредитов',
  };
}
