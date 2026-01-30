import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/grade_scale.dart';
import '../providers/settings_provider.dart';

// Баға таңдағыш / Выпадающий список оценок
class GradeDropdown extends StatelessWidget {
  final String selectedGrade;
  final ValueChanged<String> onChanged;

  const GradeDropdown({
    super.key,
    required this.selectedGrade,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = context.watch<SettingsProvider>();
    final isKazakh = settingsProvider.locale.languageCode == 'kk';

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outline),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonFormField<String>(
        isExpanded: true,
        value: selectedGrade,
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          prefixIcon: Icon(
            Icons.grade,
            color: _getGradeColor(selectedGrade),
          ),
        ),
        dropdownColor: theme.colorScheme.surface,
        items: DefaultGradeScales.scales.map((scale) {
          return DropdownMenuItem<String>(
            value: scale.letter,
            child: _buildGradeItem(context, scale, isKazakh),
          );
        }).toList(),
        onChanged: (value) {
          if (value != null) {
            onChanged(value);
          }
        },
        validator: (value) {
          if (value == null || value.isEmpty) {
            return isKazakh ? 'Баға таңдаңыз' : 'Выберите оценку';
          }
          return null;
        },
      ),
    );
  }

  // Баға элементі / Элемент оценки
  Widget _buildGradeItem(BuildContext context, GradeScale scale, bool isKazakh) {
    final theme = Theme.of(context);
    final gradeColor = _getGradeColor(scale.letter);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          // Баға әрпі / Буква оценки
          Container(
            width: 40,
            height: 30,
            decoration: BoxDecoration(
              color: gradeColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: gradeColor.withOpacity(0.3),
              ),
            ),
            child: Center(
              child: Text(
                scale.letter,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: gradeColor,
                ),
              ),
            ),
          ),
          
          const SizedBox(width: 12),
          
          // Ұпай / Баллы
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceVariant,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              scale.points.toString(),
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          
          const SizedBox(width: 12),
          
          // Сипаттама / Описание
          Expanded(
            child: Text(
              _getLocalizedDescription(scale, isKazakh),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Локализацияланған сипаттама / Локализованное описание
  String _getLocalizedDescription(GradeScale scale, bool isKazakh) {
    switch (scale.letter) {
      case 'A':
      case 'A-':
        return isKazakh ? 'Өте жақсы' : 'Отлично';
      case 'B+':
      case 'B':
      case 'B-':
        return isKazakh ? 'Жақсы' : 'Хорошо';
      case 'C+':
      case 'C':
        return isKazakh ? 'Қанағаттанарлық' : 'Удовлетворительно';
      case 'D':
      case 'F':
        return isKazakh ? 'Қанағаттанарлықсыз' : 'Неудовлетворительно';
      default:
        return scale.description;
    }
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
        return Colors.deepOrange;
      case 'F':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
