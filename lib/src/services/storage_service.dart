import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/course.dart';

// Универсальный сервис хранения / Универсальный сервис хранения
class StorageService {
  static final StorageService _instance = StorageService._internal();
  static StorageService get instance => _instance;
  
  StorageService._internal();

  static const String _coursesKey = 'courses_data';
  
  SharedPreferences? _prefs;

  // Инициализация / Инициализация
  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  // Курс қосу / Добавление курса
  Future<int> insertCourse(Course course) async {
    await init();
    final courses = await getAllCourses();
    
    // Жаңа ID генерациялау / Генерация нового ID
    final newId = courses.isEmpty ? 1 : courses.map((c) => c.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    final newCourse = course.copyWith(id: newId);
    
    courses.add(newCourse);
    await _saveCourses(courses);
    
    return newId;
  }

  // Барлық курстарды алу / Получение всех курсов
  Future<List<Course>> getAllCourses() async {
    await init();
    final coursesJson = _prefs?.getString(_coursesKey);
    
    if (coursesJson == null || coursesJson.isEmpty) {
      return [];
    }
    
    try {
      final List<dynamic> coursesList = jsonDecode(coursesJson);
      return coursesList.map((json) => Course.fromJson(json)).toList();
    } catch (e) {
      if (kDebugMode) {
        print('Курстарды жүктеу кезінде қате: $e / Ошибка при загрузке курсов: $e');
      }
      return [];
    }
  }

  // Семестр бойынша курстарды алу / Получение курсов по семестру
  Future<List<Course>> getCoursesBySemester(String semester) async {
    final allCourses = await getAllCourses();
    return allCourses.where((course) => course.semester == semester).toList();
  }

  // Курсты жаңарту / Обновление курса
  Future<int> updateCourse(Course course) async {
    await init();
    final courses = await getAllCourses();
    
    final index = courses.indexWhere((c) => c.id == course.id);
    if (index != -1) {
      courses[index] = course;
      await _saveCourses(courses);
      return 1;
    }
    
    return 0;
  }

  // Курсты жою / Удаление курса
  Future<int> deleteCourse(int id) async {
    await init();
    final courses = await getAllCourses();
    
    final initialLength = courses.length;
    courses.removeWhere((course) => course.id == id);
    
    if (courses.length < initialLength) {
      await _saveCourses(courses);
      return 1;
    }
    
    return 0;
  }

  // Семестрдегі барлық курстарды жою / Удаление всех курсов в семестре
  Future<int> deleteCoursesBySemester(String semester) async {
    await init();
    final courses = await getAllCourses();
    
    final initialLength = courses.length;
    courses.removeWhere((course) => course.semester == semester);
    
    final deletedCount = initialLength - courses.length;
    if (deletedCount > 0) {
      await _saveCourses(courses);
    }
    
    return deletedCount;
  }

  // Барлық курстарды жою / Удаление всех курсов
  Future<int> deleteAllCourses() async {
    await init();
    final courses = await getAllCourses();
    final count = courses.length;
    
    await _prefs?.remove(_coursesKey);
    return count;
  }

  // Семестрлер тізімін алу / Получение списка семестров
  Future<List<String>> getSemesters() async {
    final courses = await getAllCourses();
    final semesterSet = <String>{};
    
    for (final course in courses) {
      semesterSet.add(course.semester);
    }
    
    final semesterList = semesterSet.toList();
    semesterList.sort((a, b) => b.compareTo(a)); // Кері ретпен / В обратном порядке
    return semesterList;
  }

  // Статистика алу / Получение статистики
  Future<Map<String, dynamic>> getStatistics() async {
    final courses = await getAllCourses();
    
    final totalCourses = courses.length;
    final totalCredits = courses.fold(0, (sum, course) => sum + course.credits);
    final semesters = await getSemesters();
    final totalSemesters = semesters.length;

    return {
      'totalCourses': totalCourses,
      'totalCredits': totalCredits,
      'totalSemesters': totalSemesters,
    };
  }

  // ID бойынша курс алу / Получение курса по ID
  Future<Course?> getCourseById(int id) async {
    final courses = await getAllCourses();
    
    try {
      return courses.firstWhere((course) => course.id == id);
    } catch (e) {
      return null;
    }
  }

  // Курстарды сақтау / Сохранение курсов
  Future<void> _saveCourses(List<Course> courses) async {
    try {
      final coursesJson = jsonEncode(courses.map((course) => course.toJson()).toList());
      await _prefs?.setString(_coursesKey, coursesJson);
    } catch (e) {
      if (kDebugMode) {
        print('Курстарды сақтау кезінде қате: $e / Ошибка при сохранении курсов: $e');
      }
    }
  }

  // Дерекқорды жабу / Закрытие базы данных (SharedPreferences үшін қажет емес / Не нужно для SharedPreferences)
  Future<void> close() async {
    // SharedPreferences автоматты жабылады / SharedPreferences закрывается автоматически
  }
}
