// Қазақша локализация / Казахская локализация

class AppLocalizationsKk {
  static const Map<String, String> strings = {
    // Негізгі / Основные
    'appTitle': 'GPA Калькуляторы',
    'loading': 'Жүктелуде...',
    'error': 'Қате',
    'success': 'Сәтті',
    'cancel': 'Болдырмау',
    'save': 'Сақтау',
    'delete': 'Жою',
    'edit': 'Өңдеу',
    'add': 'Қосу',
    'ok': 'Жақсы',
    'yes': 'Иә',
    'no': 'Жоқ',

    // Навигация
    'home': 'Басты бет',
    'settings': 'Параметрлер',
    'results': 'Нәтижелер',
    'importExport': 'Импорт/Экспорт',

    // Курстар
    'courses': 'Курстар',
    'addCourse': 'Курс қосу',
    'editCourse': 'Курсты өңдеу',
    'deleteCourse': 'Курсты жою',
    'courseName': 'Курс атауы',
    'credits': 'Кредиттер',
    'grade': 'Баға',
    'semester': 'Семестр',
    'noCourses': 'Әлі курстар қосылмаған',
    'courseAdded': 'Курс сәтті қосылды',
    'courseUpdated': 'Курс сәтті жаңартылды',
    'courseDeleted': 'Курс сәтті жойылды',

    // GPA
    'gpa': 'GPA',
    'currentGPA': 'Ағымдағы GPA',
    'overallGPA': 'Жалпы GPA',
    'calculateGPA': 'GPA есептеу',

    // Параметрлер
    'language': 'Тіл',
    'theme': 'Тақырып',
    'lightTheme': 'Ашық',
    'darkTheme': 'Қараңғы',
    'systemTheme': 'Жүйелік',
    'languageSettings': 'Тіл параметрлері',
    'themeSettings': 'Тақырып параметрлері',
    'dataSettings': 'Деректер параметрлері',
    'aboutApp': 'Қосымша туралы',
    'appLanguage': 'Қосымша тілі',
    'selectLanguage': 'Тілді таңдаңыз',
    'deleteAllData': 'Барлық деректерді жою',
    'allDataWillBeDeleted': 'Барлық курстар мен деректер жойылады',
    'version': 'Нұсқа',
    'technologies': 'Технологиялар',

    // Импорт/Экспорт
    'import': 'Импорт',
    'export': 'Экспорт',
    'backup': 'Резервтік көшірме',
    'dataExported': 'Деректер сәтті экспортталды',
    'dataImported': 'Деректер сәтті импортталды',
    'exportData': 'Деректерді экспорттау',
    'importData': 'Деректерді импорттау',
    'createBackup': 'Резервтік көшірме жасау',
    'saveAllCoursesToFile': 'Барлық курстар мен деректерді файлға сақтаңыз',
    'loadCoursesFromFile': 'JSON файлынан курстарды жүктеңіз',
    'createFullBackup': 'Барлық деректер мен статистиканы қамтитын толық резервтік көшірме жасаңыз',
    'selectFile': 'Файл таңдау',
    'exportJSON': 'JSON экспорт',
    'exportCSV': 'CSV экспорт',
    'importantInfo': 'Маңызды ақпарат',
    'jsonFileInfo': '• JSON файлдары барлық курс деректерін сақтайды\n• CSV файлдары кестелік форматта экспортталады\n• Импорт кезінде бар деректер сақталады\n• Резервтік көшірме статистиканы да қамтиды',

    // Статистика
    'statistics': 'Статистика',
    'totalCourses': 'Жалпы курстар',
    'totalCredits': 'Жалпы кредиттер',
    'totalSemesters': 'Семестрлер',
    'overallStatistics': 'Жалпы статистика',
    'semesterStatistics': 'Семестр бойынша',
    'gradeDistribution': 'Баға бөлінісі',
    'progress': 'Прогресс',
    'noResults': 'Нәтижелер жоқ',
    'addCoursesToSeeResults': 'Нәтижелерді көру үшін алдымен курстар қосыңыз',
    'currentProgress': 'Ағымдағы прогресс',
    'overallProgress': 'Жалпы прогресс',
    'currentCredits': 'Ағымдағы кредиттер',
    'allSemesters': 'Барлық семестрлер',

    // Қателер
    'errorOccurred': 'Қате орын алды',
    'networkError': 'Желі қатесі',
    'databaseError': 'Дерекқор қатесі',
    'fileError': 'Файл қатесі',
    'exportError': 'Экспорт кезінде қате орын алды',
    'importError': 'Импорт кезінде қате орын алды',
    'backupError': 'Резервтік көшірме жасау кезінде қате орын алды',
    'loadingError': 'Курстарды жүктеу кезінде қате орын алды',
    'savingError': 'Сақтау кезінде қате орын алды',
    'deletingError': 'Жою кезінде қате орын алды',
    'retry': 'Қайталау',

    // Растаулар
    'confirmDelete': 'Бұл курсты жою керек пе?',
    'confirmDeleteAll': 'Барлық деректерді жою керек пе?',
    'actionCannotBeUndone': 'Бұл әрекетті қайтару мүмкін емес',
    'deleteConfirmation': 'Деректерді жою',
    'continueQuestion': 'Жалғастыру керек пе?',

    // Тексеру
    'fieldRequired': 'Бұл өріс міндетті',
    'invalidFormat': 'Жарамсыз формат',
    'courseNameRequired': 'Курс атауы міндетті',
    'creditsRequired': 'Кредиттер саны міндетті',
    'gradeRequired': 'Баға міндетті',
    'semesterRequired': 'Семестр міндетті',
    'selectGrade': 'Баға таңдаңыз',
    'courseNameTooShort': 'Курс атауы кемінде 2 таңбадан тұруы керек',
    'courseNameTooLong': 'Курс атауы 100 таңбадан аспауы керек',
    'invalidCredits': 'Кредиттер саны 1-ден 10-ға дейін болуы керек',
    'semesterTooShort': 'Семестр кемінде 3 таңбадан тұруы керек',

    // Мысалдар
    'exampleCourseName': 'Мысалы: Математика',
    'exampleCredits': 'Мысалы: 3',
    'exampleSemester': 'Мысалы: 2024/2025 Күз',

    // Бағалар
    'excellent': 'Өте жақсы',
    'good': 'Жақсы',
    'satisfactory': 'Қанағаттанарлық',
    'unsatisfactory': 'Қанағаттанарлықсыз',
    'gradeScale': 'Баға шкаласы',
    'points': 'Ұпай',

    // Splash Screen
    'gpaCalculatorApp': 'GPA есептейтін мобильді қосымша',

    // Әр түрлі
    'noFileSelected': 'Файл таңдалмады',
    'invalidFileFormat': 'Жарамсыз файл форматы',
    'fileNotFound': 'Файл табылмады',
    'backupCreated': 'Резервтік көшірме сәтті жасалды',
    'dataCleared': 'Барлық деректер жойылды',
    'refreshing': 'Жаңартылуда...',
    'firstCourse': 'Алғашқы курсыңызды қосу үшін + батырмасын басыңыз',
    'coursesCount': 'курс',
    'creditsCount': 'кредит',
  };
}
