import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../providers/theme_provider.dart';
import '../providers/course_provider.dart';

// Параметрлер экраны / Экран настроек
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = context.watch<SettingsProvider>();
    final themeProvider = context.watch<ThemeProvider>();
    final courseProvider = context.watch<CourseProvider>();
    final isKazakh = settingsProvider.locale.languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(
        title: Text(isKazakh ? 'Параметрлер' : 'Настройки'),
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Тіл параметрлері / Языковые настройки
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.language,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        isKazakh ? 'Тіл параметрлері' : 'Языковые настройки',
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    title: Text(isKazakh ? 'Қосымша тілі' : 'Язык приложения'),
                    subtitle: Text(settingsProvider.currentLanguageName),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () => _showLanguageDialog(context, settingsProvider),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Тақырып параметрлері / Настройки темы
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        themeProvider.themeIcon,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        isKazakh ? 'Тақырып параметрлері' : 'Настройки темы',
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...themeProvider.availableThemes.map(
                    (themeData) => RadioListTile<ThemeMode>(
                      title: Text(themeData['name'] as String),
                      value: themeData['mode'] as ThemeMode,
                      groupValue: themeProvider.themeMode,
                      onChanged: (value) {
                        if (value != null) {
                          themeProvider.setThemeMode(value);
                        }
                      },
                      secondary: Icon(themeData['icon'] as IconData),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Деректер параметрлері / Настройки данных
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.storage,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        isKazakh ? 'Деректер параметрлері' : 'Настройки данных',
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: const Icon(Icons.delete_forever, color: Colors.red),
                    title: Text(
                      isKazakh ? 'Барлық деректерді жою' : 'Удалить все данные',
                      style: const TextStyle(color: Colors.red),
                    ),
                    subtitle: Text(
                      isKazakh
                          ? 'Барлық курстар мен деректер жойылады'
                          : 'Все курсы и данные будут удалены',
                    ),
                    onTap: () => _showDeleteAllDialog(context, courseProvider, isKazakh),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Қосымша туралы / О приложении
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        isKazakh ? 'Қосымша туралы' : 'О приложении',
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: const Icon(Icons.school),
                    title: const Text('GPA Calculator'),
                    subtitle: Text(
                      isKazakh
                          ? 'Нұсқа: 1.0.0\nGPA есептейтін мобильді қосымша'
                          : 'Версия: 1.0.0\nМобильное приложение для расчёта GPA',
                    ),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.code),
                    title: Text(
                      isKazakh ? 'Технологиялар' : 'Технологии',
                    ),
                    subtitle: const Text('Flutter • Dart • SQLite • Provider'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  // Тіл таңдау диалогы / Диалог выбора языка
  void _showLanguageDialog(BuildContext context, SettingsProvider settingsProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          settingsProvider.locale.languageCode == 'kk'
              ? 'Тілді таңдаңыз'
              : 'Выберите язык',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: settingsProvider.availableLanguages
              .map(
                (language) => RadioListTile<String>(
                  title: Text(language['nativeName']!),
                  value: language['code']!,
                  groupValue: settingsProvider.locale.languageCode,
                  onChanged: (value) {
                    if (value != null) {
                      settingsProvider.setLanguage(value);
                      Navigator.pop(context);
                    }
                  },
                ),
              )
              .toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              settingsProvider.locale.languageCode == 'kk'
                  ? 'Болдырмау'
                  : 'Отмена',
            ),
          ),
        ],
      ),
    );
  }

  // Барлық деректерді жою диалогы / Диалог удаления всех данных
  void _showDeleteAllDialog(
    BuildContext context,
    CourseProvider courseProvider,
    bool isKazakh,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          isKazakh ? 'Деректерді жою' : 'Удаление данных',
        ),
        content: Text(
          isKazakh
              ? 'Барлық курстар мен деректер жойылады. Бұл әрекетті қайтару мүмкін емес. Жалғастыру керек пе?'
              : 'Все курсы и данные будут удалены. Это действие нельзя отменить. Продолжить?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(isKazakh ? 'Болдырмау' : 'Отмена'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              
              final success = await courseProvider.clearAllData();
              
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? (isKazakh
                              ? 'Барлық деректер жойылды'
                              : 'Все данные удалены')
                          : (isKazakh
                              ? 'Деректерді жою кезінде қате орын алды'
                              : 'Ошибка при удалении данных'),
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
}
