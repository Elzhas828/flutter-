// Баға шкаласы моделі / Модель шкалы оценок
class GradeScale {
  final String letter;      // Әріп бағасы / Буквенная оценка
  final double points;      // Ұпай / Баллы
  final String description; // Сипаттама / Описание

  const GradeScale({
    required this.letter,
    required this.points,
    required this.description,
  });

  // JSON-ға түрлендіру / Преобразование в JSON
  Map<String, dynamic> toJson() {
    return {
      'letter': letter,
      'points': points,
      'description': description,
    };
  }

  // JSON-нан құру / Создание из JSON
  factory GradeScale.fromJson(Map<String, dynamic> json) {
    return GradeScale(
      letter: json['letter'] as String,
      points: (json['points'] as num).toDouble(),
      description: json['description'] as String,
    );
  }

  @override
  String toString() {
    return '$letter ($points)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GradeScale &&
        other.letter == letter &&
        other.points == points &&
        other.description == description;
  }

  @override
  int get hashCode {
    return letter.hashCode ^ points.hashCode ^ description.hashCode;
  }
}

// Стандартты баға шкаласы / Стандартная шкала оценок
class DefaultGradeScales {
  static const List<GradeScale> scales = [
    GradeScale(letter: 'A', points: 4.0, description: 'Отлично / Өте жақсы'),
    GradeScale(letter: 'A-', points: 3.7, description: 'Отлично / Өте жақсы'),
    GradeScale(letter: 'B+', points: 3.3, description: 'Хорошо / Жақсы'),
    GradeScale(letter: 'B', points: 3.0, description: 'Хорошо / Жақсы'),
    GradeScale(letter: 'B-', points: 2.7, description: 'Хорошо / Жақсы'),
    GradeScale(letter: 'C+', points: 2.3, description: 'Удовлетворительно / Қанағаттанарлық'),
    GradeScale(letter: 'C', points: 2.0, description: 'Удовлетворительно / Қанағаттанарлық'),
    GradeScale(letter: 'D', points: 1.0, description: 'Неудовлетворительно / Қанағаттанарлықсыз'),
    GradeScale(letter: 'F', points: 0.0, description: 'Неудовлетворительно / Қанағаттанарлықсыз'),
  ];

  // Әріп бойынша ұпай табу / Поиск баллов по букве
  static double getPointsByLetter(String letter) {
    final scale = scales.firstWhere(
      (scale) => scale.letter == letter,
      orElse: () => const GradeScale(letter: 'F', points: 0.0, description: ''),
    );
    return scale.points;
  }

  // Барлық әріптерді алу / Получение всех букв
  static List<String> getAllLetters() {
    return scales.map((scale) => scale.letter).toList();
  }

  // Баға шкаласын Map ретінде алу / Получение шкалы оценок как Map
  static Map<String, double> getGradeMap() {
    return Map.fromEntries(
      scales.map((scale) => MapEntry(scale.letter, scale.points)),
    );
  }
}
