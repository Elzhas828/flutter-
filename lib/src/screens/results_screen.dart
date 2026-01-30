import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';
import '../providers/settings_provider.dart';
import '../models/grade_scale.dart';
import '../widgets/statistics_chart.dart';
import '../services/pdf_service.dart';

// Нәтижелер экраны / Экран результатов
class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = context.watch<SettingsProvider>();
    final courseProvider = context.watch<CourseProvider>();
    final isKazakh = settingsProvider.locale.languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(
        title: Text(isKazakh ? 'Нәтижелер' : 'Результаты'),
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () async {
              if (courseProvider.courses.isNotEmpty) {
                await PdfService.instance.generateAndShareReport(
                  courseProvider.courses,
                  courseProvider.calculateOverallGPA(),
                );
              }
            },
          ),
        ],
      ),
      body: courseProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : courseProvider.courses.isEmpty
              ? _buildEmptyState(context, isKazakh)
              : _buildResultsContent(context, courseProvider, isKazakh),
    );
  }

  // Бос күй / Пустое состояние
  Widget _buildEmptyState(BuildContext context, bool isKazakh) {
    final theme = Theme.of(context);
    
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.analytics_outlined,
            size: 64,
            color: theme.colorScheme.outline,
          ),
          const SizedBox(height: 16),
          Text(
            isKazakh ? 'Нәтижелер жоқ' : 'Нет результатов',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: theme.colorScheme.outline,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isKazakh
                ? 'Нәтижелерді көру үшін алдымен курстар қосыңыз'
                : 'Добавьте курсы, чтобы увидеть результаты',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.outline,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Нәтижелер мазмұны / Содержимое результатов
  Widget _buildResultsContent(
    BuildContext context,
    CourseProvider courseProvider,
    bool isKazakh,
  ) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Жалпы статистика / Общая статистика
        _buildOverallStatistics(context, courseProvider, isKazakh),
        
        const SizedBox(height: 16),
        
        // Семестр бойынша статистика / Статистика по семестрам
        _buildSemesterStatistics(context, courseProvider, isKazakh),
        
        const SizedBox(height: 16),

        // График GPA / График GPA
        Card(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  isKazakh ? 'GPA Өзгерісі' : 'Изменение GPA',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              SizedBox(
                height: 300,
                child: StatisticsChart(courses: courseProvider.courses),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Баға бөлінісі / Распределение оценок
        
        const SizedBox(height: 16),
        
        // Баға бөлінісі / Распределение оценок
        _buildGradeDistribution(context, courseProvider, isKazakh),
        
        const SizedBox(height: 16),
        
        // Прогресс көрсеткіші / Индикатор прогресса
        _buildProgressIndicator(context, courseProvider, isKazakh),
      ],
    );
  }

  // Жалпы статистика / Общая статистика
  Widget _buildOverallStatistics(
    BuildContext context,
    CourseProvider courseProvider,
    bool isKazakh,
  ) {
    final theme = Theme.of(context);
    final overallGPA = courseProvider.calculateOverallGPA();
    final totalCredits = courseProvider.courses.fold(0, (sum, course) => sum + course.credits);
    final totalCourses = courseProvider.courses.length;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.analytics,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Text(
                  isKazakh ? 'Жалпы статистика' : 'Общая статистика',
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    overallGPA.toStringAsFixed(2),
                    isKazakh ? 'Жалпы GPA' : 'Общий GPA',
                    Icons.grade,
                    _getGPAColor(overallGPA),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    totalCredits.toString(),
                    isKazakh ? 'Жалпы кредиттер' : 'Всего кредитов',
                    Icons.credit_score,
                    theme.colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    totalCourses.toString(),
                    isKazakh ? 'Жалпы курстар' : 'Всего курсов',
                    Icons.book,
                    theme.colorScheme.secondary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    courseProvider.semesters.length.toString(),
                    isKazakh ? 'Семестрлер' : 'Семестров',
                    Icons.calendar_today,
                    theme.colorScheme.tertiary,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Семестр бойынша статистика / Статистика по семестрам
  Widget _buildSemesterStatistics(
    BuildContext context,
    CourseProvider courseProvider,
    bool isKazakh,
  ) {
    final theme = Theme.of(context);
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.timeline,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Text(
                  isKazakh ? 'Семестр бойынша' : 'По семестрам',
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...courseProvider.semesters.map(
              (semester) {
                final semesterGPA = courseProvider.calculateGPA(semester: semester);
                final semesterCredits = courseProvider.getTotalCredits(semester: semester);
                final semesterCourses = courseProvider.courses
                    .where((course) => course.semester == semester)
                    .length;
                
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Container(
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          semester,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'GPA: ${semesterGPA.toStringAsFixed(2)}',
                              style: TextStyle(
                                color: _getGPAColor(semesterGPA),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${isKazakh ? 'Кредиттер' : 'Кредитов'}: $semesterCredits',
                            ),
                            Text(
                              '${isKazakh ? 'Курстар' : 'Курсов'}: $semesterCourses',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Баға бөлінісі / Распределение оценок
  Widget _buildGradeDistribution(
    BuildContext context,
    CourseProvider courseProvider,
    bool isKazakh,
  ) {
    final theme = Theme.of(context);
    final gradeCount = <String, int>{};
    
    // Бағаларды санау / Подсчёт оценок
    for (final course in courseProvider.courses) {
      gradeCount[course.grade] = (gradeCount[course.grade] ?? 0) + 1;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.pie_chart,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Text(
                  isKazakh ? 'Баға бөлінісі' : 'Распределение оценок',
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...DefaultGradeScales.getAllLetters().map(
              (grade) {
                final count = gradeCount[grade] ?? 0;
                final percentage = courseProvider.courses.isNotEmpty
                    ? (count / courseProvider.courses.length * 100)
                    : 0.0;
                
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 30,
                        child: Text(
                          grade,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: percentage / 100,
                          backgroundColor: theme.colorScheme.surfaceVariant,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _getGradeColor(grade),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 60,
                        child: Text(
                          '$count (${percentage.toStringAsFixed(1)}%)',
                          style: theme.textTheme.bodySmall,
                          textAlign: TextAlign.end,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Прогресс көрсеткіші / Индикатор прогресса
  Widget _buildProgressIndicator(
    BuildContext context,
    CourseProvider courseProvider,
    bool isKazakh,
  ) {
    final theme = Theme.of(context);
    final overallGPA = courseProvider.calculateOverallGPA();
    final maxGPA = 4.0;
    final progress = overallGPA / maxGPA;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.trending_up,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Text(
                  isKazakh ? 'Прогресс' : 'Прогресс',
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: theme.colorScheme.surfaceVariant,
              valueColor: AlwaysStoppedAnimation<Color>(_getGPAColor(overallGPA)),
              minHeight: 8,
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${overallGPA.toStringAsFixed(2)} / $maxGPA',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: _getGPAColor(overallGPA),
                  ),
                ),
                Text(
                  '${(progress * 100).toStringAsFixed(1)}%',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Статистика карточкасы / Карточка статистики
  Widget _buildStatCard(
    BuildContext context,
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // GPA түсін алу / Получение цвета GPA
  Color _getGPAColor(double gpa) {
    if (gpa >= 3.5) return Colors.green;
    if (gpa >= 3.0) return Colors.blue;
    if (gpa >= 2.5) return Colors.orange;
    return Colors.red;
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
