import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../models/course.dart';
import 'storage_service.dart';

// Импорт/Экспорт қызметі / Сервис импорта/экспорта
class ImportExportService {
  static final ImportExportService _instance = ImportExportService._internal();
  static ImportExportService get instance => _instance;
  
  ImportExportService._internal();

  // Деректерді JSON файлына экспорттау / Экспорт данных в JSON файл
  Future<String?> exportToJson() async {
    try {
      // Барлық курстарды алу / Получение всех курсов
      final courses = await StorageService.instance.getAllCourses();
      
      // JSON форматына түрлендіру / Преобразование в формат JSON
      final exportData = {
        'app_name': 'GPA Calculator',
        'version': '1.0.0',
        'export_date': DateTime.now().toIso8601String(),
        'courses': courses.map((course) => course.toJson()).toList(),
      };

      // JSON жолына түрлендіру / Преобразование в JSON строку
      final jsonString = const JsonEncoder.withIndent('  ').convert(exportData);
      
      // Файл жолын алу / Получение пути к файлу
      final directory = await getApplicationDocumentsDirectory();
      final fileName = 'gpa_export_${DateTime.now().millisecondsSinceEpoch}.json';
      final filePath = '${directory.path}/$fileName';
      
      // Файлға жазу / Запись в файл
      final file = File(filePath);
      await file.writeAsString(jsonString);
      
      return filePath;
    } catch (e) {
      throw Exception('Экспорт кезінде қате орын алды: $e / Ошибка при экспорте: $e');
    }
  }

  // JSON файлынан деректерді импорттау / Импорт данных из JSON файла
  Future<ImportResult> importFromJson() async {
    try {
      // Файл таңдау / Выбор файла
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (result == null || result.files.isEmpty) {
        return ImportResult(
          success: false,
          message: 'Файл таңдалмады / Файл не выбран',
        );
      }

      final file = File(result.files.single.path!);
      final jsonString = await file.readAsString();
      
      // JSON түрлендіру / Парсинг JSON
      final jsonData = jsonDecode(jsonString) as Map<String, dynamic>;
      
      // Деректерді тексеру / Проверка данных
      if (!jsonData.containsKey('courses')) {
        return ImportResult(
          success: false,
          message: 'Жарамсыз файл форматы / Неверный формат файла',
        );
      }

      final coursesData = jsonData['courses'] as List<dynamic>;
      final courses = coursesData
          .map((courseJson) => Course.fromJson(courseJson as Map<String, dynamic>))
          .toList();

      // Дерекқорға қосу / Добавление в базу данных
      int importedCount = 0;
      for (final course in courses) {
        try {
          await StorageService.instance.insertCourse(course);
          importedCount++;
        } catch (e) {
          // Қате болса, жалғастыру / При ошибке продолжаем
          continue;
        }
      }

      return ImportResult(
        success: true,
        message: 'Сәтті импорт: $importedCount курс / Успешный импорт: $importedCount курсов',
        importedCount: importedCount,
      );
    } catch (e) {
      return ImportResult(
        success: false,
        message: 'Импорт кезінде қате орын алды: $e / Ошибка при импорте: $e',
      );
    }
  }

  // Деректерді CSV форматына экспорттау / Экспорт данных в формат CSV
  Future<String?> exportToCsv() async {
    try {
      final courses = await StorageService.instance.getAllCourses();
      
      // CSV тақырыптары / CSV заголовки
      final csvLines = <String>[
        'Курс атауы,Кредиттер,Баға,Семестр,Құрылған күні',
        'Название курса,Кредиты,Оценка,Семестр,Дата создания'
      ];
      
      // Курстарды CSV жолдарына түрлендіру / Преобразование курсов в CSV строки
      for (final course in courses) {
        final line = [
          '"${course.name}"',
          course.credits.toString(),
          course.grade,
          '"${course.semester}"',
          course.createdAt.toIso8601String(),
        ].join(',');
        csvLines.add(line);
      }
      
      final csvContent = csvLines.join('\n');
      
      // Файл жолын алу / Получение пути к файлу
      final directory = await getApplicationDocumentsDirectory();
      final fileName = 'gpa_export_${DateTime.now().millisecondsSinceEpoch}.csv';
      final filePath = '${directory.path}/$fileName';
      
      // Файлға жазу / Запись в файл
      final file = File(filePath);
      await file.writeAsString(csvContent);
      
      return filePath;
    } catch (e) {
      throw Exception('CSV экспорт кезінде қате орын алды: $e / Ошибка при CSV экспорте: $e');
    }
  }

  // Резервтік көшірме жасау / Создание резервной копии
  Future<String?> createBackup() async {
    try {
      final courses = await StorageService.instance.getAllCourses();
      final statistics = await StorageService.instance.getStatistics();
      
      final backupData = {
        'app_name': 'GPA Calculator',
        'backup_date': DateTime.now().toIso8601String(),
        'version': '1.0.0',
        'statistics': statistics,
        'courses': courses.map((course) => course.toJson()).toList(),
      };

      final jsonString = const JsonEncoder.withIndent('  ').convert(backupData);
      
      final directory = await getApplicationDocumentsDirectory();
      final fileName = 'gpa_backup_${DateTime.now().millisecondsSinceEpoch}.json';
      final filePath = '${directory.path}/$fileName';
      
      final file = File(filePath);
      await file.writeAsString(jsonString);
      
      return filePath;
    } catch (e) {
      throw Exception('Резервтік көшірме жасау кезінде қате: $e / Ошибка при создании резервной копии: $e');
    }
  }
}

// Импорт нәтижесі / Результат импорта
class ImportResult {
  final bool success;
  final String message;
  final int importedCount;

  ImportResult({
    required this.success,
    required this.message,
    this.importedCount = 0,
  });
}
