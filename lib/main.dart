import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';

import 'src/providers/course_provider.dart';
import 'src/providers/settings_provider.dart';
import 'src/providers/theme_provider.dart';
import 'src/screens/splash_screen.dart';
import 'src/l10n/app_localizations.dart';
import 'src/services/database_service.dart';

void main() async {
  // Flutter инициализациясы / Flutter инициализациясы
  WidgetsFlutterBinding.ensureInitialized();
  
  // Параметрлерді жүктеу / Загрузка настроек
  final prefs = await SharedPreferences.getInstance();
  
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  
  const MyApp({super.key, required this.prefs});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Тақырып провайдері / Провайдер темы
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(prefs),
        ),
        // Параметрлер провайдері / Провайдер настроек
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(prefs),
        ),
        // Курстар провайдері / Провайдер курсов
        ChangeNotifierProvider(
          create: (_) => CourseProvider(),
        ),
      ],
      child: Consumer2<ThemeProvider, SettingsProvider>(
        builder: (context, themeProvider, settingsProvider, child) {
          return MaterialApp(
            title: 'GPA Calculator',
            debugShowCheckedModeBanner: false,
            
            // Тақырып / Тема
            // Тақырып / Тема
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF2563EB), // Royal Blue
                brightness: Brightness.light,
                surface: const Color(0xFFF8FAFC), // Slate 50
              ),
              textTheme: GoogleFonts.outfitTextTheme(),
              cardTheme: CardThemeData(
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                color: Colors.white,
              ),
              appBarTheme: const AppBarTheme(
                centerTitle: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
              ),
            ),
            darkTheme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color(0xFF3B82F6), // Blue 500
                brightness: Brightness.dark,
                surface: const Color(0xFF0F172A), // Slate 900
              ),
              scaffoldBackgroundColor: const Color(0xFF020617), // Slate 950
              textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
              cardTheme: CardThemeData(
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                color: const Color(0xFF1E293B), // Slate 800
              ),
              appBarTheme: const AppBarTheme(
                centerTitle: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
              ),
            ),
            themeMode: themeProvider.themeMode,
            
            // Локализация / Локализация
            locale: settingsProvider.locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('ru', ''), // Русский
              Locale('kk', ''), // Қазақша
            ],
            
            // Басты экран / Главный экран
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
