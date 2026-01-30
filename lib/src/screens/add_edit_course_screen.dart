import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/course.dart';
import '../models/grade_scale.dart';
import '../providers/course_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/grade_dropdown.dart';
import '../utils/validators.dart';

// Курс қосу/өңдеу экраны / Экран добавления/редактирования курса
class AddEditCourseScreen extends StatefulWidget {
  final Course? course; // Өңдеу үшін курс / Курс для редактирования

  const AddEditCourseScreen({super.key, this.course});

  @override
  State<AddEditCourseScreen> createState() => _AddEditCourseScreenState();
}

class _AddEditCourseScreenState extends State<AddEditCourseScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _creditsController;
  late final TextEditingController _semesterController;
  
  String _selectedGrade = 'A';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    
    // Контроллерлерді инициализациялау / Инициализация контроллеров
    _nameController = TextEditingController(text: widget.course?.name ?? '');
    _creditsController = TextEditingController(
      text: widget.course?.credits.toString() ?? '',
    );
    _semesterController = TextEditingController(
      text: widget.course?.semester ?? _getCurrentSemester(),
    );
    
    if (widget.course != null) {
      _selectedGrade = widget.course!.grade;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _creditsController.dispose();
    _semesterController.dispose();
    super.dispose();
  }

  // Ағымдағы семестрді алу / Получение текущего семестра
  String _getCurrentSemester() {
    final now = DateTime.now();
    final year = now.year;
    final month = now.month;
    
    // Семестрді анықтау / Определение семестра
    if (month >= 9 || month <= 1) {
      return '$year/${year + 1} Күз / Осень';
    } else if (month >= 2 && month <= 6) {
      return '$year/${year + 1} Көктем / Весна';
    } else {
      return '$year Жаз / Лето';
    }
  }

  // Курсты сақтау / Сохранение курса
  Future<void> _saveCourse() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final courseProvider = context.read<CourseProvider>();
      
      final course = Course(
        id: widget.course?.id,
        name: _nameController.text.trim(),
        credits: int.parse(_creditsController.text.trim()),
        grade: _selectedGrade,
        semester: _semesterController.text.trim(),
        createdAt: widget.course?.createdAt ?? DateTime.now(),
      );

      bool success;
      if (widget.course == null) {
        // Жаңа курс қосу / Добавление нового курса
        success = await courseProvider.addCourse(course);
      } else {
        // Бар курсты жаңарту / Обновление существующего курса
        success = await courseProvider.updateCourse(course);
      }

      if (success && mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.course == null
                  ? (context.read<SettingsProvider>().locale.languageCode == 'kk'
                      ? 'Курс сәтті қосылды'
                      : 'Курс успешно добавлен')
                  : (context.read<SettingsProvider>().locale.languageCode == 'kk'
                      ? 'Курс сәтті жаңартылды'
                      : 'Курс успешно обновлён'),
            ),
            backgroundColor: Colors.green,
          ),
        );
      } else if (courseProvider.error != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(courseProvider.error!),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              context.read<SettingsProvider>().locale.languageCode == 'kk'
                  ? 'Қате орын алды: $e'
                  : 'Произошла ошибка: $e',
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = context.watch<SettingsProvider>();
    final isKazakh = settingsProvider.locale.languageCode == 'kk';
    final isEditing = widget.course != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing
              ? (isKazakh ? 'Курсты өңдеу' : 'Редактировать курс')
              : (isKazakh ? 'Курс қосу' : 'Добавить курс'),
        ),
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
        actions: [
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          else
            TextButton(
              onPressed: _saveCourse,
              child: Text(
                isKazakh ? 'Сақтау' : 'Сохранить',
                style: TextStyle(
                  color: theme.colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            // Курс атауы / Название курса
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.book,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isKazakh ? 'Курс атауы' : 'Название курса',
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _nameController,
                      decoration: InputDecoration(
                        hintText: isKazakh
                            ? 'Мысалы: Математика'
                            : 'Например: Математика',
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.subject),
                      ),
                      validator: Validators.validateCourseName,
                      textInputAction: TextInputAction.next,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Кредиттер саны / Количество кредитов
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.credit_score,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isKazakh ? 'Кредиттер саны' : 'Количество кредитов',
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _creditsController,
                      decoration: InputDecoration(
                        hintText: isKazakh ? 'Мысалы: 3' : 'Например: 3',
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.numbers),
                      ),
                      keyboardType: TextInputType.number,
                      validator: Validators.validateCredits,
                      textInputAction: TextInputAction.next,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Баға / Оценка
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.grade,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isKazakh ? 'Баға' : 'Оценка',
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    GradeDropdown(
                      selectedGrade: _selectedGrade,
                      onChanged: (grade) {
                        setState(() {
                          _selectedGrade = grade;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Семестр / Семестр
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isKazakh ? 'Семестр' : 'Семестр',
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _semesterController,
                      decoration: InputDecoration(
                        hintText: isKazakh
                            ? 'Мысалы: 2024/2025 Күз'
                            : 'Например: 2024/2025 Осень',
                        border: const OutlineInputBorder(),
                        prefixIcon: const Icon(Icons.event),
                      ),
                      validator: Validators.validateSemester,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _saveCourse(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Баға шкаласы ақпараты / Информация о шкале оценок
            Card(
              color: theme.colorScheme.surfaceVariant,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          isKazakh ? 'Баға шкаласы' : 'Шкала оценок',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...DefaultGradeScales.scales.map(
                      (scale) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              scale.letter,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                            Text(
                              scale.points.toString(),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
