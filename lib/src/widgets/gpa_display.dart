import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';
import '../providers/settings_provider.dart';

// GPA көрсеткіші / Отображение GPA
class GPADisplay extends StatelessWidget {
  const GPADisplay({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final courseProvider = context.watch<CourseProvider>();
    final settingsProvider = context.watch<SettingsProvider>();
    final isKazakh = settingsProvider.locale.languageCode == 'kk';

    final currentGPA = courseProvider.calculateGPA();
    final overallGPA = courseProvider.calculateOverallGPA();
    final currentCredits = courseProvider.getTotalCredits();
    final totalCredits = courseProvider.courses.fold(0, (sum, course) => sum + course.credits);

    return Card(
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2563EB), // Royal Blue
              Color(0xFF1E40AF), // Darker Blue
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2563EB).withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Басты GPA көрсеткіші / Основной показатель GPA
              Row(
                children: [
                  Expanded(
                    child: _buildGPASection(
                      context,
                      currentGPA,
                      isKazakh ? 'Ағымдағы GPA' : 'Текущий GPA',
                      isKazakh ? courseProvider.currentSemester : courseProvider.currentSemester,
                      true,
                    ),
                  ),
                  if (courseProvider.semesters.length > 1) ...[
                    Container(
                      width: 1,
                      height: 60,
                      color: Colors.white.withOpacity(0.2),
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                    ),
                    Expanded(
                      child: _buildGPASection(
                        context,
                        overallGPA,
                        isKazakh ? 'Жалпы GPA' : 'Общий GPA',
                        isKazakh ? 'Барлық семестрлер' : 'Все семестры',
                        false,
                      ),
                    ),
                  ],
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Кредиттер ақпараты / Информация о кредитах
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildCreditInfo(
                        context,
                        currentCredits,
                        isKazakh ? 'Ағымдағы кредиттер' : 'Текущие кредиты',
                        Icons.credit_score,
                      ),
                    ),
                    if (courseProvider.semesters.length > 1) ...[
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildCreditInfo(
                          context,
                          totalCredits,
                          isKazakh ? 'Жалпы кредиттер' : 'Всего кредитов',
                          Icons.school,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // GPA прогресс индикаторы / Индикаторы прогресса GPA
              _buildProgressIndicators(context, currentGPA, overallGPA, isKazakh),
            ],
          ),
        ),
      ),
    );
  }

  // GPA бөлімі / Раздел GPA
  Widget _buildGPASection(
    BuildContext context,
    double gpa,
    String title,
    String subtitle,
    bool isPrimary,
  ) {
    final theme = Theme.of(context);
    final gpaColor = _getGPAColor(gpa);
    
    return Column(
      children: [
        Text(
          gpa.toStringAsFixed(2),
          style: theme.textTheme.headlineLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: isPrimary ? 36 : 28,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            color: Colors.white.withOpacity(0.9),
            fontWeight: FontWeight.w600,
          ),
        ),
        if (subtitle.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }

  // Кредит ақпараты / Информация о кредитах
  Widget _buildCreditInfo(
    BuildContext context,
    int credits,
    String label,
    IconData icon,
  ) {
    final theme = Theme.of(context);
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 20,
          color: Colors.white,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                credits.toString(),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Прогресс индикаторлары / Индикаторы прогресса
  Widget _buildProgressIndicators(
    BuildContext context,
    double currentGPA,
    double overallGPA,
    bool isKazakh,
  ) {
    final theme = Theme.of(context);
    
    return Column(
      children: [
        // Ағымдағы GPA прогресс / Прогресс текущего GPA
        _buildProgressBar(
          context,
          currentGPA,
          isKazakh ? 'Ағымдағы прогресс' : 'Текущий прогресс',
          _getGPAColor(currentGPA),
        ),
        
        if (overallGPA != currentGPA) ...[
          const SizedBox(height: 12),
          // Жалпы GPA прогресс / Прогресс общего GPA
          _buildProgressBar(
            context,
            overallGPA,
            isKazakh ? 'Жалпы прогресс' : 'Общий прогресс',
            _getGPAColor(overallGPA),
          ),
        ],
      ],
    );
  }

  // Прогресс жолағы / Полоса прогресса
  Widget _buildProgressBar(
    BuildContext context,
    double gpa,
    String label,
    Color color,
  ) {
    final theme = Theme.of(context);
    final progress = gpa / 4.0; // Максимум 4.0 GPA
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.white.withOpacity(0.8),
              ),
            ),
            Text(
              '${(progress * 100).toStringAsFixed(1)}%',
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.white.withOpacity(0.2),
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 6,
        ),
      ],
    );
  }

  // GPA түсін алу / Получение цвета GPA
  Color _getGPAColor(double gpa) {
    if (gpa >= 3.5) return Colors.green;
    if (gpa >= 3.0) return Colors.blue;
    if (gpa >= 2.5) return Colors.orange;
    if (gpa >= 2.0) return Colors.deepOrange;
    return Colors.red;
  }
}
