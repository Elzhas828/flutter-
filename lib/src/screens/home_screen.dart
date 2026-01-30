import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/course_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/course_card.dart';
import '../widgets/gpa_display.dart';
import 'add_edit_course_screen.dart';
import 'settings_screen.dart';
import 'results_screen.dart';
import 'import_export_screen.dart';
import 'auth/login_screen.dart';
import '../services/postgres_service.dart';

// Басты экран / Главный экран
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Курстарды жаңарту / Обновление курсов
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().loadCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsProvider = context.watch<SettingsProvider>();
    final isKazakh = settingsProvider.locale.languageCode == 'kk';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isKazakh ? 'GPA Калькуляторы' : 'GPA Калькулятор',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
        elevation: 0,
        actions: [
          // Профиль / Логин
          IconButton(
            onPressed: () {
              if (PostgresService.instance.currentUserId != null) {
                // TODO: Navigate to Profile or show logout dialog
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Are you sure you want to logout?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () async {
                          await PostgresService.instance.signOut();
                          Navigator.pop(context);
                          // Refresh courses to show local data or empty state
                          context.read<CourseProvider>().loadCourses();
                        },
                        child: const Text('Logout'),
                      ),
                    ],
                  ),
                );
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                ).then((_) {
                  // Refresh courses after returning from login screen
                  context.read<CourseProvider>().loadCourses();
                });
              }
            },
            icon: Icon(PostgresService.instance.currentUserId != null ? Icons.person : Icons.login),
          ),
          // Нәтижелер батырмасы / Кнопка результатов
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ResultsScreen(),
                ),
              );
            },
            icon: const Icon(Icons.analytics),
            tooltip: isKazakh ? 'Нәтижелер' : 'Результаты',
          ),
          // Импорт/Экспорт батырмасы / Кнопка импорта/экспорта
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ImportExportScreen(),
                ),
              );
            },
            icon: const Icon(Icons.import_export),
            tooltip: isKazakh ? 'Импорт/Экспорт' : 'Импорт/Экспорт',
          ),
          // Параметрлер батырмасы / Кнопка настроек
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SettingsScreen(),
                ),
              );
            },
            icon: const Icon(Icons.settings),
            tooltip: isKazakh ? 'Параметрлер' : 'Настройки',
          ),
        ],
      ),
      body: Consumer<CourseProvider>(
        builder: (context, courseProvider, child) {
          if (courseProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (courseProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: theme.colorScheme.error,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    courseProvider.error!,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.error,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      courseProvider.clearError();
                      courseProvider.loadCourses();
                    },
                    child: Text(isKazakh ? 'Қайталау' : 'Повторить'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: courseProvider.loadCourses,
            child: CustomScrollView(
              slivers: [
                // GPA көрсеткіші / Отображение GPA
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: GPADisplay(),
                  ),
                ),

                // Семестр таңдағыш / Селектор семестра
                if (courseProvider.semesters.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_today,
                                color: theme.colorScheme.primary,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                isKazakh ? 'Семестр:' : 'Семестр:',
                                style: theme.textTheme.titleMedium,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: DropdownButton<String>(
                                  value: courseProvider.currentSemester.isEmpty
                                      ? null
                                      : courseProvider.currentSemester,
                                  isExpanded: true,
                                  underline: Container(),
                                  items: courseProvider.semesters
                                      .map((semester) => DropdownMenuItem(
                                            value: semester,
                                            child: Text(semester),
                                          ))
                                      .toList(),
                                  onChanged: (value) {
                                    if (value != null) {
                                      courseProvider.setCurrentSemester(value);
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                // Курстар тізімі / Список курсов
                if (courseProvider.currentSemesterCourses.isEmpty)
                  SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.school_outlined,
                            size: 64,
                            color: theme.colorScheme.outline,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            isKazakh
                                ? 'Әлі курстар қосылмаған'
                                : 'Курсы ещё не добавлены',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            isKazakh
                                ? 'Алғашқы курсыңызды қосу үшін + батырмасын басыңыз'
                                : 'Нажмите кнопку + чтобы добавить первый курс',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.all(16.0),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final course = courseProvider.currentSemesterCourses[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: CourseCard(course: course),
                          );
                        },
                        childCount: courseProvider.currentSemesterCourses.length,
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddEditCourseScreen(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: Text(isKazakh ? 'Курс қосу' : 'Добавить курс'),
      ),
    );
  }
}
