import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/course.dart';
import '../models/grade_scale.dart';
import '../providers/course_provider.dart';
import '../providers/settings_provider.dart';
import '../screens/add_edit_course_screen.dart';

// Курс карточкасы / Карточка курса
class CourseCard extends StatelessWidget {
  final Course course;

  const CourseCard({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = context.watch<SettingsProvider>();
    final isKazakh = settingsProvider.locale.languageCode == 'kk';
    final gradePoints = DefaultGradeScales.getPointsByLetter(course.grade);

    return Card(
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => _editCourse(context),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Курс атауы және баға / Название курса и оценка
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.name,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          course.semester,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.outline,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: _getGradeColor(course.grade).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _getGradeColor(course.grade).withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      course.grade,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: _getGradeColor(course.grade),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Кредиттер мен ұпай / Кредиты и баллы
              Row(
                children: [
                  Expanded(
                    child: _buildInfoChip(
                      context,
                      Icons.credit_score,
                      isKazakh ? 'Кредиттер' : 'Кредиты',
                      course.credits.toString(),
                      theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildInfoChip(
                      context,
                      Icons.grade,
                      isKazakh ? 'Ұпай' : 'Баллы',
                      gradePoints.toStringAsFixed(1),
                      _getGradeColor(course.grade),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Әрекеттер / Действия
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () => _editCourse(context),
                    icon: const Icon(Icons.edit, size: 18),
                    label: Text(isKazakh ? 'Өңдеу' : 'Изменить'),
                    style: TextButton.styleFrom(
                      foregroundColor: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: () => _deleteCourse(context, isKazakh),
                    icon: const Icon(Icons.delete, size: 18),
                    label: Text(isKazakh ? 'Жою' : 'Удалить'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Ақпарат чипі / Информационный чип
  Widget _buildInfoChip(
    BuildContext context,
    IconData icon,
    String label,
    String value,
    Color color,
  ) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: color,
                    fontSize: 10,
                  ),
                ),
                Text(
                  value,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Курсты өңдеу / Редактирование курса
  void _editCourse(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditCourseScreen(course: course),
      ),
    );
  }

  // Курсты жою / Удаление курса
  void _deleteCourse(BuildContext context, bool isKazakh) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isKazakh ? 'Курсты жою' : 'Удаление курса'),
        content: Text(
          isKazakh
              ? '"${course.name}" курсын жою керек пе? Бұл әрекетті қайтару мүмкін емес.'
              : 'Удалить курс "${course.name}"? Это действие нельзя отменить.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(isKazakh ? 'Болдырмау' : 'Отмена'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              
              final courseProvider = context.read<CourseProvider>();
              final success = await courseProvider.deleteCourse(course.id!);
              
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? (isKazakh
                              ? 'Курс сәтті жойылды'
                              : 'Курс успешно удалён')
                          : (isKazakh
                              ? 'Курсты жою кезінде қате орын алды'
                              : 'Ошибка при удалении курса'),
                    ),
                    backgroundColor: success ? Colors.green : Colors.red,
                  ),
                );
              }
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(isKazakh ? 'Жою' : 'Удалить'),
          ),
        ],
      ),
    );
  }

  // Баға түсін алу / Получение цвета оценки
  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'A':
      case 'A-':
        return Colors.green;
      case 'B+':
      case 'B':
      case 'B-':
        return Colors.blue;
      case 'C+':
      case 'C':
        return Colors.orange;
      case 'D':
      case 'F':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
