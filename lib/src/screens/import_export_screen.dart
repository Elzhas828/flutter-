import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';
import '../providers/settings_provider.dart';
import '../services/import_export_service.dart';

// Импорт/Экспорт экраны / Экран импорта/экспорта
class ImportExportScreen extends StatefulWidget {
  const ImportExportScreen({super.key});

  @override
  State<ImportExportScreen> createState() => _ImportExportScreenState();
}

class _ImportExportScreenState extends State<ImportExportScreen> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = context.watch<SettingsProvider>();
    final courseProvider = context.watch<CourseProvider>();
    final isKazakh = settingsProvider.locale.languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(
        title: Text(isKazakh ? 'Импорт/Экспорт' : 'Импорт/Экспорт'),
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                // Экспорт бөлімі / Раздел экспорта
                _buildExportSection(context, courseProvider, isKazakh),
                
                const SizedBox(height: 24),
                
                // Импорт бөлімі / Раздел импорта
                _buildImportSection(context, courseProvider, isKazakh),
                
                const SizedBox(height: 24),
                
                // Резервтік көшірме / Резервное копирование
                _buildBackupSection(context, isKazakh),
                
                const SizedBox(height: 24),
                
                // Ақпарат / Информация
                _buildInfoSection(context, isKazakh),
              ],
            ),
    );
  }

  // Экспорт бөлімі / Раздел экспорта
  Widget _buildExportSection(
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
                  Icons.upload,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 12),
                Text(
                  isKazakh ? 'Деректерді экспорттау' : 'Экспорт данных',
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              isKazakh
                  ? 'Барлық курстар мен деректерді файлға сақтаңыз'
                  : 'Сохраните все курсы и данные в файл',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: courseProvider.courses.isEmpty
                        ? null
                        : () => _exportToJson(isKazakh),
                    icon: const Icon(Icons.download),
                    label: Text(isKazakh ? 'JSON экспорт' : 'Экспорт JSON'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: courseProvider.courses.isEmpty
                        ? null
                        : () => _exportToCsv(isKazakh),
                    icon: const Icon(Icons.table_chart),
                    label: Text(isKazakh ? 'CSV экспорт' : 'Экспорт CSV'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Импорт бөлімі / Раздел импорта
  Widget _buildImportSection(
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
                  Icons.download,
                  color: theme.colorScheme.secondary,
                ),
                const SizedBox(width: 12),
                Text(
                  isKazakh ? 'Деректерді импорттау' : 'Импорт данных',
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              isKazakh
                  ? 'JSON файлынан курстарды жүктеңіз'
                  : 'Загрузите курсы из JSON файла',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _importFromJson(courseProvider, isKazakh),
                icon: const Icon(Icons.upload_file),
                label: Text(isKazakh ? 'Файл таңдау' : 'Выбрать файл'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.secondary,
                  foregroundColor: theme.colorScheme.onSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Резервтік көшірме бөлімі / Раздел резервного копирования
  Widget _buildBackupSection(BuildContext context, bool isKazakh) {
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
                  Icons.backup,
                  color: theme.colorScheme.tertiary,
                ),
                const SizedBox(width: 12),
                Text(
                  isKazakh ? 'Резервтік көшірме' : 'Резервное копирование',
                  style: theme.textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              isKazakh
                  ? 'Барлық деректер мен статистиканы қамтитын толық резервтік көшірме жасаңыз'
                  : 'Создайте полную резервную копию, включающую все данные и статистику',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _createBackup(isKazakh),
                icon: const Icon(Icons.save),
                label: Text(isKazakh ? 'Резервтік көшірме жасау' : 'Создать резервную копию'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.tertiary,
                  foregroundColor: theme.colorScheme.onTertiary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Ақпарат бөлімі / Раздел информации
  Widget _buildInfoSection(BuildContext context, bool isKazakh) {
    final theme = Theme.of(context);
    
    return Card(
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
                const SizedBox(width: 12),
                Text(
                  isKazakh ? 'Маңызды ақпарат' : 'Важная информация',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              isKazakh
                  ? '• JSON файлдары барлық курс деректерін сақтайды\n'
                    '• CSV файлдары кестелік форматта экспортталады\n'
                    '• Импорт кезінде бар деректер сақталады\n'
                    '• Резервтік көшірме статистиканы да қамтиды'
                  : '• JSON файлы сохраняет все данные курсов\n'
                    '• CSV файлы экспортируются в табличном формате\n'
                    '• При импорте существующие данные сохраняются\n'
                    '• Резервная копия также включает статистику',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // JSON экспорт / Экспорт JSON
  Future<void> _exportToJson(bool isKazakh) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final filePath = await ImportExportService.instance.exportToJson();
      
      if (mounted && filePath != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isKazakh
                  ? 'Деректер сәтті экспортталды: $filePath'
                  : 'Данные успешно экспортированы: $filePath',
            ),
            backgroundColor: Colors.green,
            action: SnackBarAction(
              label: isKazakh ? 'Жақсы' : 'ОК',
              onPressed: () {},
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isKazakh
                  ? 'Экспорт кезінде қате орын алды: $e'
                  : 'Ошибка при экспорте: $e',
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

  // CSV экспорт / Экспорт CSV
  Future<void> _exportToCsv(bool isKazakh) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final filePath = await ImportExportService.instance.exportToCsv();
      
      if (mounted && filePath != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isKazakh
                  ? 'CSV файлы сәтті экспортталды: $filePath'
                  : 'CSV файл успешно экспортирован: $filePath',
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isKazakh
                  ? 'CSV экспорт кезінде қате орын алды: $e'
                  : 'Ошибка при CSV экспорте: $e',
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

  // JSON импорт / Импорт JSON
  Future<void> _importFromJson(CourseProvider courseProvider, bool isKazakh) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final result = await ImportExportService.instance.importFromJson();
      
      if (mounted) {
        if (result.success) {
          // Курстарды қайта жүктеу / Перезагрузка курсов
          await courseProvider.loadCourses();
          
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result.message),
              backgroundColor: Colors.green,
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isKazakh
                  ? 'Импорт кезінде қате орын алды: $e'
                  : 'Ошибка при импорте: $e',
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

  // Резервтік көшірме жасау / Создание резервной копии
  Future<void> _createBackup(bool isKazakh) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final filePath = await ImportExportService.instance.createBackup();
      
      if (mounted && filePath != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isKazakh
                  ? 'Резервтік көшірме сәтті жасалды: $filePath'
                  : 'Резервная копия успешно создана: $filePath',
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isKazakh
                  ? 'Резервтік көшірме жасау кезінде қате орын алды: $e'
                  : 'Ошибка при создании резервной копии: $e',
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
}
