import 'package:postgres/postgres.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'dart:io';
import '../models/course.dart';

class PostgresService {
  static final PostgresService _instance = PostgresService._internal();
  static PostgresService get instance => _instance;

  PostgresService._internal();

  Connection? _connection;
  int? _currentUserId;

  // Connection Settings
  // For Android Emulator, use 10.0.2.2 to access host localhost
  // For Windows/iOS Simulator, use localhost or 127.0.0.1
  static String get _host {
    if (Platform.isAndroid) return '10.0.2.2';
    return 'localhost';
  }
  static const int _port = 5432;
  static const String _database = 'elzhas'; // Your DB name from pgAdmin
  static const String _username = 'postgres'; // Your DB user
  static const String _password = 'Elzhas2007'; // REPLACE THIS

  int? get currentUserId => _currentUserId;

  Future<void> connect() async {
    if (_connection != null && _connection!.isOpen) return;

    try {
      _connection = await Connection.open(
        Endpoint(
          host: _host,
          database: _database,
          username: _username,
          password: _password,
        ),
        settings: const ConnectionSettings(sslMode: SslMode.disable),
      );
      print('Connected to PostgreSQL');
    } catch (e) {
      print('Failed to connect to PostgreSQL: $e');
      rethrow;
    }
  }

  // Auth: Sign Up
  Future<void> signUp(String email, String password, String name) async {
    await connect();
    final hashedPassword = sha256.convert(utf8.encode(password)).toString();
    
    await _connection!.execute(
      Sql.named('INSERT INTO users (name, email, password_hash) VALUES (@name, @email, @pass)'),
      parameters: {
        'name': name,
        'email': email,
        'pass': hashedPassword,
      },
    );
  }

  // Auth: Sign In
  Future<bool> signIn(String email, String password) async {
    await connect();
    final hashedPassword = sha256.convert(utf8.encode(password)).toString();

    final result = await _connection!.execute(
      Sql.named('SELECT id FROM users WHERE email = @email AND password_hash = @pass'),
      parameters: {
        'email': email,
        'pass': hashedPassword,
      },
    );

    if (result.isNotEmpty) {
      _currentUserId = result.first[0] as int;
      return true;
    }
    return false;
  }

  Future<void> signOut() async {
    _currentUserId = null;
    // Optional: close connection
  }

  // Database: Get All Courses
  Future<List<Course>> getCourses() async {
    if (_currentUserId == null) return [];
    await connect();

    final result = await _connection!.execute(
      Sql.named('SELECT id, name, credits, grade, semester, created_at FROM courses WHERE user_id = @uid ORDER BY created_at DESC'),
      parameters: {'uid': _currentUserId},
    );

    return result.map((row) {
      return Course(
        id: row[0] as int,
        name: row[1] as String,
        credits: row[2] as int,
        grade: row[3] as String,
        semester: row[4] as String,
        createdAt: row[5] as DateTime,
      );
    }).toList();
  }

  // Database: Insert Course
  Future<void> insertCourse(Course course) async {
    if (_currentUserId == null) return;
    await connect();

    await _connection!.execute(
      Sql.named('INSERT INTO courses (user_id, name, credits, grade, semester, created_at) VALUES (@uid, @name, @credits, @grade, @semester, @created)'),
      parameters: {
        'uid': _currentUserId,
        'name': course.name,
        'credits': course.credits,
        'grade': course.grade,
        'semester': course.semester,
        'created': DateTime.now().toUtc(),
      },
    );
  }

  // Database: Update Course
  Future<void> updateCourse(Course course) async {
    if (_currentUserId == null || course.id == null) return;
    await connect();

    await _connection!.execute(
      Sql.named('UPDATE courses SET name=@name, credits=@credits, grade=@grade, semester=@semester WHERE id=@id AND user_id=@uid'),
      parameters: {
        'id': course.id,
        'uid': _currentUserId,
        'name': course.name,
        'credits': course.credits,
        'grade': course.grade,
        'semester': course.semester,
      },
    );
  }

  // Database: Delete Course
  Future<void> deleteCourse(int courseId) async {
    if (_currentUserId == null) return;
    await connect();

    await _connection!.execute(
      Sql.named('DELETE FROM courses WHERE id=@id AND user_id=@uid'),
      parameters: {
        'id': courseId,
        'uid': _currentUserId,
      },
    );
  }
}
