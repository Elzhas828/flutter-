import 'package:flutter_test/flutter_test.dart';
import 'package:gpa_calculator/src/models/course.dart';
import 'package:gpa_calculator/src/models/grade_scale.dart';
import 'package:gpa_calculator/src/utils/validators.dart';

void main() {
  group('GPA Calculator Tests', () {
    // GPA есептеу тесттері / Тесты расчёта GPA
    group('GPA Calculation Tests', () {
      test('calculateGPA with single course', () {
        // Бір курспен GPA есептеу / Расчёт GPA с одним курсом
        final courses = [
          Course(
            name: 'Математика',
            credits: 3,
            grade: 'A',
            semester: '2024/2025 Күз',
          ),
        ];

        double totalPoints = 0.0;
        int totalCredits = 0;

        for (final course in courses) {
          final gradePoints = DefaultGradeScales.getPointsByLetter(course.grade);
          totalPoints += gradePoints * course.credits;
          totalCredits += course.credits;
        }

        final gpa = totalCredits > 0 ? totalPoints / totalCredits : 0.0;
        expect(gpa, equals(4.0));
      });

      test('calculateGPA with multiple courses', () {
        // Бірнеше курспен GPA есептеу / Расчёт GPA с несколькими курсами
        final courses = [
          Course(
            name: 'Математика',
            credits: 3,
            grade: 'A',
            semester: '2024/2025 Күз',
          ),
          Course(
            name: 'Физика',
            credits: 4,
            grade: 'B',
            semester: '2024/2025 Күз',
          ),
          Course(
            name: 'Химия',
            credits: 2,
            grade: 'A-',
            semester: '2024/2025 Күз',
          ),
        ];

        double totalPoints = 0.0;
        int totalCredits = 0;

        for (final course in courses) {
          final gradePoints = DefaultGradeScales.getPointsByLetter(course.grade);
          totalPoints += gradePoints * course.credits;
          totalCredits += course.credits;
        }

        final gpa = totalCredits > 0 ? totalPoints / totalCredits : 0.0;
        
        // Күтілетін нәтиже: (4.0*3 + 3.0*4 + 3.7*2) / (3+4+2) = 33.4 / 9 = 3.711...
        expect(gpa, closeTo(3.71, 0.01));
      });

      test('calculateGPA with empty courses list', () {
        // Бос курстар тізімімен GPA есептеу / Расчёт GPA с пустым списком курсов
        final courses = <Course>[];
        
        double totalPoints = 0.0;
        int totalCredits = 0;

        for (final course in courses) {
          final gradePoints = DefaultGradeScales.getPointsByLetter(course.grade);
          totalPoints += gradePoints * course.credits;
          totalCredits += course.credits;
        }

        final gpa = totalCredits > 0 ? totalPoints / totalCredits : 0.0;
        expect(gpa, equals(0.0));
      });

      test('calculateGPA with failing grades', () {
        // Төмен бағалармен GPA есептеу / Расчёт GPA с низкими оценками
        final courses = [
          Course(
            name: 'Курс 1',
            credits: 3,
            grade: 'F',
            semester: '2024/2025 Күз',
          ),
          Course(
            name: 'Курс 2',
            credits: 2,
            grade: 'D',
            semester: '2024/2025 Күз',
          ),
        ];

        double totalPoints = 0.0;
        int totalCredits = 0;

        for (final course in courses) {
          final gradePoints = DefaultGradeScales.getPointsByLetter(course.grade);
          totalPoints += gradePoints * course.credits;
          totalCredits += course.credits;
        }

        final gpa = totalCredits > 0 ? totalPoints / totalCredits : 0.0;
        
        // Күтілетін нәтиже: (0.0*3 + 1.0*2) / (3+2) = 2.0 / 5 = 0.4
        expect(gpa, equals(0.4));
      });
    });

    // Баға шкаласы тесттері / Тесты шкалы оценок
    group('Grade Scale Tests', () {
      test('getPointsByLetter returns correct points', () {
        expect(DefaultGradeScales.getPointsByLetter('A'), equals(4.0));
        expect(DefaultGradeScales.getPointsByLetter('A-'), equals(3.7));
        expect(DefaultGradeScales.getPointsByLetter('B+'), equals(3.3));
        expect(DefaultGradeScales.getPointsByLetter('B'), equals(3.0));
        expect(DefaultGradeScales.getPointsByLetter('B-'), equals(2.7));
        expect(DefaultGradeScales.getPointsByLetter('C+'), equals(2.3));
        expect(DefaultGradeScales.getPointsByLetter('C'), equals(2.0));
        expect(DefaultGradeScales.getPointsByLetter('D'), equals(1.0));
        expect(DefaultGradeScales.getPointsByLetter('F'), equals(0.0));
      });

      test('getPointsByLetter returns 0.0 for invalid grade', () {
        expect(DefaultGradeScales.getPointsByLetter('X'), equals(0.0));
        expect(DefaultGradeScales.getPointsByLetter(''), equals(0.0));
        expect(DefaultGradeScales.getPointsByLetter('Z+'), equals(0.0));
      });

      test('getAllLetters returns all grade letters', () {
        final letters = DefaultGradeScales.getAllLetters();
        expect(letters, contains('A'));
        expect(letters, contains('A-'));
        expect(letters, contains('B+'));
        expect(letters, contains('B'));
        expect(letters, contains('B-'));
        expect(letters, contains('C+'));
        expect(letters, contains('C'));
        expect(letters, contains('D'));
        expect(letters, contains('F'));
        expect(letters.length, equals(9));
      });
    });

    // Курс моделі тесттері / Тесты модели курса
    group('Course Model Tests', () {
      test('Course creation and properties', () {
        final course = Course(
          name: 'Тест курсы',
          credits: 3,
          grade: 'A',
          semester: '2024/2025 Күз',
        );

        expect(course.name, equals('Тест курсы'));
        expect(course.credits, equals(3));
        expect(course.grade, equals('A'));
        expect(course.semester, equals('2024/2025 Күз'));
        expect(course.id, isNull);
      });

      test('Course toMap and fromMap', () {
        final originalCourse = Course(
          id: 1,
          name: 'Математика',
          credits: 4,
          grade: 'B+',
          semester: '2024/2025 Көктем',
          createdAt: DateTime(2024, 1, 15),
        );

        final map = originalCourse.toMap();
        final restoredCourse = Course.fromMap(map);

        expect(restoredCourse.id, equals(originalCourse.id));
        expect(restoredCourse.name, equals(originalCourse.name));
        expect(restoredCourse.credits, equals(originalCourse.credits));
        expect(restoredCourse.grade, equals(originalCourse.grade));
        expect(restoredCourse.semester, equals(originalCourse.semester));
        expect(restoredCourse.createdAt, equals(originalCourse.createdAt));
      });

      test('Course toJson and fromJson', () {
        final originalCourse = Course(
          name: 'Физика',
          credits: 3,
          grade: 'A-',
          semester: '2024/2025 Жаз',
          createdAt: DateTime(2024, 6, 1),
        );

        final json = originalCourse.toJson();
        final restoredCourse = Course.fromJson(json);

        expect(restoredCourse.name, equals(originalCourse.name));
        expect(restoredCourse.credits, equals(originalCourse.credits));
        expect(restoredCourse.grade, equals(originalCourse.grade));
        expect(restoredCourse.semester, equals(originalCourse.semester));
        expect(restoredCourse.createdAt, equals(originalCourse.createdAt));
      });

      test('Course copyWith', () {
        final originalCourse = Course(
          id: 1,
          name: 'Химия',
          credits: 2,
          grade: 'B',
          semester: '2024/2025 Күз',
        );

        final updatedCourse = originalCourse.copyWith(
          name: 'Органикалық химия',
          grade: 'A',
        );

        expect(updatedCourse.id, equals(originalCourse.id));
        expect(updatedCourse.name, equals('Органикалық химия'));
        expect(updatedCourse.credits, equals(originalCourse.credits));
        expect(updatedCourse.grade, equals('A'));
        expect(updatedCourse.semester, equals(originalCourse.semester));
      });
    });

    // Валидация тесттері / Тесты валидации
    group('Validation Tests', () {
      test('validateCourseName', () {
        // Дұрыс атаулар / Правильные названия
        expect(Validators.validateCourseName('Математика'), isNull);
        expect(Validators.validateCourseName('Компьютерлік ғылым'), isNull);
        expect(Validators.validateCourseName('CS-101'), isNull);

        // Қате атаулар / Неправильные названия
        expect(Validators.validateCourseName(''), isNotNull);
        expect(Validators.validateCourseName('   '), isNotNull);
        expect(Validators.validateCourseName('А'), isNotNull); // Тым қысқа / Слишком короткое
        expect(Validators.validateCourseName('А' * 101), isNotNull); // Тым ұзын / Слишком длинное
      });

      test('validateCredits', () {
        // Дұрыс кредиттер / Правильные кредиты
        expect(Validators.validateCredits('1'), isNull);
        expect(Validators.validateCredits('3'), isNull);
        expect(Validators.validateCredits('10'), isNull);

        // Қате кредиттер / Неправильные кредиты
        expect(Validators.validateCredits(''), isNotNull);
        expect(Validators.validateCredits('0'), isNotNull);
        expect(Validators.validateCredits('11'), isNotNull);
        expect(Validators.validateCredits('abc'), isNotNull);
        expect(Validators.validateCredits('-1'), isNotNull);
      });

      test('validateSemester', () {
        // Дұрыс семестрлер / Правильные семестры
        expect(Validators.validateSemester('2024/2025 Күз'), isNull);
        expect(Validators.validateSemester('Көктем 2024'), isNull);
        expect(Validators.validateSemester('Fall 2024'), isNull);

        // Қате семестрлер / Неправильные семестры
        expect(Validators.validateSemester(''), isNotNull);
        expect(Validators.validateSemester('   '), isNotNull);
        expect(Validators.validateSemester('24'), isNotNull); // Тым қысқа / Слишком короткое
        expect(Validators.validateSemester('А' * 51), isNotNull); // Тым ұзын / Слишком длинное
      });

      test('validateGrade', () {
        // Дұрыс бағалар / Правильные оценки
        expect(Validators.validateGrade('A'), isNull);
        expect(Validators.validateGrade('A-'), isNull);
        expect(Validators.validateGrade('B+'), isNull);
        expect(Validators.validateGrade('F'), isNull);

        // Қате бағалар / Неправильные оценки
        expect(Validators.validateGrade(''), isNotNull);
        expect(Validators.validateGrade('X'), isNotNull);
        expect(Validators.validateGrade('A+'), isNotNull);
        expect(Validators.validateGrade('E'), isNotNull);
      });
    });

    // Мок деректер тесттері / Тесты с мок-данными
    group('Mock Data Tests', () {
      test('Sample courses GPA calculation', () {
        // Үлгі курстар / Образцы курсов
        final sampleCourses = [
          Course(
            name: 'Математикалық анализ',
            credits: 4,
            grade: 'A',
            semester: '2024/2025 Күз',
          ),
          Course(
            name: 'Программалау негіздері',
            credits: 3,
            grade: 'A-',
            semester: '2024/2025 Күз',
          ),
          Course(
            name: 'Физика',
            credits: 3,
            grade: 'B+',
            semester: '2024/2025 Күз',
          ),
          Course(
            name: 'Ағылшын тілі',
            credits: 2,
            grade: 'B',
            semester: '2024/2025 Күз',
          ),
          Course(
            name: 'Қазақ тілі',
            credits: 2,
            grade: 'A',
            semester: '2024/2025 Күз',
          ),
        ];

        double totalPoints = 0.0;
        int totalCredits = 0;

        for (final course in sampleCourses) {
          final gradePoints = DefaultGradeScales.getPointsByLetter(course.grade);
          totalPoints += gradePoints * course.credits;
          totalCredits += course.credits;
        }

        final gpa = totalCredits > 0 ? totalPoints / totalCredits : 0.0;
        
        // Күтілетін нәтиже: (4.0*4 + 3.7*3 + 3.3*3 + 3.0*2 + 4.0*2) / 14 = 51.0 / 14 ≈ 3.64
        expect(gpa, closeTo(3.64, 0.01));
        expect(totalCredits, equals(14));
      });

      test('Different semesters courses', () {
        final courses = [
          Course(
            name: 'Курс 1',
            credits: 3,
            grade: 'A',
            semester: '2023/2024 Күз',
          ),
          Course(
            name: 'Курс 2',
            credits: 4,
            grade: 'B',
            semester: '2023/2024 Көктем',
          ),
          Course(
            name: 'Курс 3',
            credits: 2,
            grade: 'A-',
            semester: '2024/2025 Күз',
          ),
        ];

        // Семестр бойынша бөлу / Разделение по семестрам
        final fall2023 = courses.where((c) => c.semester == '2023/2024 Күз').toList();
        final spring2024 = courses.where((c) => c.semester == '2023/2024 Көктем').toList();
        final fall2024 = courses.where((c) => c.semester == '2024/2025 Күз').toList();

        expect(fall2023.length, equals(1));
        expect(spring2024.length, equals(1));
        expect(fall2024.length, equals(1));

        // Әр семестрдің GPA-сын есептеу / Расчёт GPA каждого семестра
        expect(fall2023.first.grade, equals('A'));
        expect(spring2024.first.grade, equals('B'));
        expect(fall2024.first.grade, equals('A-'));
      });
    });
  });
}
