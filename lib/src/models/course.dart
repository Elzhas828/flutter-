// Курс моделі / Модель курса
class Course {
  final int? id;
  final String name;        // Курс атауы / Название курса
  final int credits;        // Кредиттер саны / Количество кредитов
  final String grade;       // Баға / Оценка
  final String semester;    // Семестр / Семестр
  final DateTime createdAt; // Құрылған уақыты / Время создания

  Course({
    this.id,
    required this.name,
    required this.credits,
    required this.grade,
    required this.semester,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Дерекқордан объект құру / Создание объекта из базы данных
  factory Course.fromMap(Map<String, dynamic> map) {
    return Course(
      id: map['id'] as int?,
      name: map['name'] as String,
      credits: map['credits'] as int,
      grade: map['grade'] as String,
      semester: map['semester'] as String,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  // Дерекқорға сақтау үшін Map-қа түрлендіру / Преобразование в Map для сохранения в БД
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'credits': credits,
      'grade': grade,
      'semester': semester,
      'created_at': createdAt.toIso8601String(),
    };
  }

  // JSON-ға түрлендіру / Преобразование в JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'credits': credits,
      'grade': grade,
      'semester': semester,
      'created_at': createdAt.toIso8601String(),
    };
  }

  // JSON-нан құру / Создание из JSON
  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      name: json['name'] as String,
      credits: json['credits'] as int,
      grade: json['grade'] as String,
      semester: json['semester'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  // Көшірме құру / Создание копии
  Course copyWith({
    int? id,
    String? name,
    int? credits,
    String? grade,
    String? semester,
    DateTime? createdAt,
  }) {
    return Course(
      id: id ?? this.id,
      name: name ?? this.name,
      credits: credits ?? this.credits,
      grade: grade ?? this.grade,
      semester: semester ?? this.semester,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'Course{id: $id, name: $name, credits: $credits, grade: $grade, semester: $semester}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Course &&
        other.id == id &&
        other.name == name &&
        other.credits == credits &&
        other.grade == grade &&
        other.semester == semester;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        credits.hashCode ^
        grade.hashCode ^
        semester.hashCode;
  }
}
