// Деректерді тексеру / Валидаторы данных

class Validators {
  // Курс атауын тексеру / Валидация названия курса
  static String? validateCourseName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Курс атауы міндетті / Название курса обязательно';
    }
    
    if (value.trim().length < 2) {
      return 'Курс атауы кемінде 2 таңбадан тұруы керек / Название курса должно содержать минимум 2 символа';
    }
    
    if (value.trim().length > 100) {
      return 'Курс атауы 100 таңбадан аспауы керек / Название курса не должно превышать 100 символов';
    }
    
    // Арнайы таңбаларды тексеру / Проверка специальных символов
    final RegExp validChars = RegExp(r'^[a-zA-Zа-яА-ЯәіңғүұқөһӘІҢҒҮҰҚӨҺ0-9\s\-_.,()]+$');
    if (!validChars.hasMatch(value.trim())) {
      return 'Курс атауында жарамсыз таңбалар бар / Название курса содержит недопустимые символы';
    }
    
    return null;
  }

  // Кредиттерді тексеру / Валидация кредитов
  static String? validateCredits(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Кредиттер саны міндетті / Количество кредитов обязательно';
    }
    
    final int? credits = int.tryParse(value.trim());
    
    if (credits == null) {
      return 'Кредиттер саны бүтін сан болуы керек / Количество кредитов должно быть целым числом';
    }
    
    if (credits < 1) {
      return 'Кредиттер саны 1-ден кем болмауы керек / Количество кредитов не может быть меньше 1';
    }
    
    if (credits > 10) {
      return 'Кредиттер саны 10-нан аспауы керек / Количество кредитов не должно превышать 10';
    }
    
    return null;
  }

  // Семестрді тексеру / Валидация семестра
  static String? validateSemester(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Семестр міндетті / Семестр обязателен';
    }
    
    if (value.trim().length < 3) {
      return 'Семестр кемінде 3 таңбадан тұруы керек / Семестр должен содержать минимум 3 символа';
    }
    
    if (value.trim().length > 50) {
      return 'Семестр 50 таңбадан аспауы керек / Семестр не должен превышать 50 символов';
    }
    
    return null;
  }

  // Бағаны тексеру / Валидация оценки
  static String? validateGrade(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Баға міндетті / Оценка обязательна';
    }
    
    final List<String> validGrades = ['A', 'A-', 'B+', 'B', 'B-', 'C+', 'C', 'D', 'F'];
    
    if (!validGrades.contains(value.trim())) {
      return 'Жарамсыз баға / Недопустимая оценка';
    }
    
    return null;
  }

  // Email тексеру / Валидация email
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email міндетті / Email обязателен';
    }
    
    final RegExp emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Жарамсыз email форматы / Неверный формат email';
    }
    
    return null;
  }

  // Телефон нөмірін тексеру / Валидация номера телефона
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Телефон міндетті емес / Телефон не обязателен
    }
    
    // Тек сандар мен кейбір таңбаларды қабылдау / Принимать только цифры и некоторые символы
    final RegExp phoneRegex = RegExp(r'^[\+]?[0-9\s\-\(\)]{7,15}$');
    
    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Жарамсыз телефон нөмірі / Неверный номер телефона';
    }
    
    return null;
  }

  // Құпия сөзді тексеру / Валидация пароля
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Құпия сөз міндетті / Пароль обязателен';
    }
    
    if (value.length < 6) {
      return 'Құпия сөз кемінде 6 таңбадан тұруы керек / Пароль должен содержать минимум 6 символов';
    }
    
    if (value.length > 50) {
      return 'Құпия сөз 50 таңбадан аспауы керек / Пароль не должен превышать 50 символов';
    }
    
    return null;
  }

  // Жасты тексеру / Валидация возраста
  static String? validateAge(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // Жас міндетті емес / Возраст не обязателен
    }
    
    final int? age = int.tryParse(value.trim());
    
    if (age == null) {
      return 'Жас бүтін сан болуы керек / Возраст должен быть целым числом';
    }
    
    if (age < 16) {
      return 'Жас 16-дан кем болмауы керек / Возраст не может быть меньше 16';
    }
    
    if (age > 100) {
      return 'Жас 100-ден аспауы керек / Возраст не должен превышать 100';
    }
    
    return null;
  }

  // Файл атауын тексеру / Валидация имени файла
  static String? validateFileName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Файл атауы міндетті / Имя файла обязательно';
    }
    
    // Windows/Linux жарамсыз таңбалары / Недопустимые символы Windows/Linux
    final RegExp invalidChars = RegExp(r'[<>:"/\\|?*]');
    
    if (invalidChars.hasMatch(value.trim())) {
      return 'Файл атауында жарамсыз таңбалар бар / Имя файла содержит недопустимые символы';
    }
    
    if (value.trim().length > 255) {
      return 'Файл атауы 255 таңбадан аспауы керек / Имя файла не должно превышать 255 символов';
    }
    
    return null;
  }

  // URL тексеру / Валидация URL
  static String? validateUrl(String? value) {
    if (value == null || value.trim().isEmpty) {
      return null; // URL міндетті емес / URL не обязателен
    }
    
    try {
      final uri = Uri.parse(value.trim());
      if (!uri.hasScheme || (!uri.scheme.startsWith('http'))) {
        return 'Жарамсыз URL форматы / Неверный формат URL';
      }
    } catch (e) {
      return 'Жарамсыз URL форматы / Неверный формат URL';
    }
    
    return null;
  }

  // Сандық мәнді тексеру / Валидация числового значения
  static String? validateNumericValue(
    String? value, {
    double? min,
    double? max,
    bool required = true,
    String? fieldName,
  }) {
    if (value == null || value.trim().isEmpty) {
      if (required) {
        return '${fieldName ?? 'Мән'} міндетті / ${fieldName ?? 'Значение'} обязательно';
      }
      return null;
    }
    
    final double? numValue = double.tryParse(value.trim());
    
    if (numValue == null) {
      return '${fieldName ?? 'Мән'} сан болуы керек / ${fieldName ?? 'Значение'} должно быть числом';
    }
    
    if (min != null && numValue < min) {
      return '${fieldName ?? 'Мән'} $min-дан кем болмауы керек / ${fieldName ?? 'Значение'} не может быть меньше $min';
    }
    
    if (max != null && numValue > max) {
      return '${fieldName ?? 'Мән'} $max-тан аспауы керек / ${fieldName ?? 'Значение'} не должно превышать $max';
    }
    
    return null;
  }

  // Мәтін ұзындығын тексеру / Валидация длины текста
  static String? validateTextLength(
    String? value, {
    int? minLength,
    int? maxLength,
    bool required = true,
    String? fieldName,
  }) {
    if (value == null || value.trim().isEmpty) {
      if (required) {
        return '${fieldName ?? 'Өріс'} міндетті / ${fieldName ?? 'Поле'} обязательно';
      }
      return null;
    }
    
    final int length = value.trim().length;
    
    if (minLength != null && length < minLength) {
      return '${fieldName ?? 'Өріс'} кемінде $minLength таңбадан тұруы керек / ${fieldName ?? 'Поле'} должно содержать минимум $minLength символов';
    }
    
    if (maxLength != null && length > maxLength) {
      return '${fieldName ?? 'Өріс'} $maxLength таңбадан аспауы керек / ${fieldName ?? 'Поле'} не должно превышать $maxLength символов';
    }
    
    return null;
  }

  // Тек әріптерді тексеру / Валидация только букв
  static String? validateLettersOnly(String? value, {bool required = true}) {
    if (value == null || value.trim().isEmpty) {
      if (required) {
        return 'Бұл өріс міндетті / Это поле обязательно';
      }
      return null;
    }
    
    final RegExp lettersOnly = RegExp(r'^[a-zA-Zа-яА-ЯәіңғүұқөһӘІҢҒҮҰҚӨҺ\s]+$');
    
    if (!lettersOnly.hasMatch(value.trim())) {
      return 'Тек әріптер рұқсат етілген / Разрешены только буквы';
    }
    
    return null;
  }

  // Тек сандарды тексеру / Валидация только цифр
  static String? validateNumbersOnly(String? value, {bool required = true}) {
    if (value == null || value.trim().isEmpty) {
      if (required) {
        return 'Бұл өріс міндетті / Это поле обязательно';
      }
      return null;
    }
    
    final RegExp numbersOnly = RegExp(r'^[0-9]+$');
    
    if (!numbersOnly.hasMatch(value.trim())) {
      return 'Тек сандар рұқсат етілген / Разрешены только цифры';
    }
    
    return null;
  }
}
