# 🔧 Қателерді шешу және FAQ / Устранение ошибок и FAQ

## 🚨 Жиі кездесетін қателер / Частые ошибки

### 1. 📦 `flutter pub get` қатесі / Ошибка flutter pub get

#### Симптомдар / Симптомы:
```
Running "flutter pub get" in gpa_calculator...
pub get failed (server unavailable) -- attempting retry 1 in 1 second...
```

#### Шешімдер / Решения:
```bash
# 1. Интернет байланысын тексеріңіз / Проверьте интернет соединение
ping google.com

# 2. Flutter кэшін тазалаңыз / Очистите кэш Flutter
flutter clean
flutter pub cache repair

# 3. Прокси параметрлерін тексеріңіз / Проверьте настройки прокси
flutter config --no-analytics
flutter doctor

# 4. Қайталап көріңіз / Попробуйте снова
flutter pub get
```

---

### 2. 🤖 Android Gradle қатесі / Ошибка Android Gradle

#### Симптомдар / Симптомы:
```
FAILURE: Build failed with an exception.
* What went wrong:
Could not resolve all files for configuration ':app:debugCompileClasspath'.
```

#### Шешімдер / Решения:
```bash
# 1. Gradle файлдарын тазалаңыз / Очистите файлы Gradle
cd android
./gradlew clean
cd ..

# 2. Flutter тазалаңыз / Очистите Flutter
flutter clean
flutter pub get

# 3. Android Studio-да Gradle Sync / Gradle Sync в Android Studio
# File -> Sync Project with Gradle Files

# 4. JDK нұсқасын тексеріңіз / Проверьте версию JDK
# Android Studio -> Settings -> Build -> Build Tools -> Gradle -> Gradle JDK
```

---

### 3. 🍎 iOS құру қатесі / Ошибка сборки iOS

#### Симптомдар / Симптомы:
```
Xcode build done.                                           
Failed to build iOS app
Error output from Xcode build:
```

#### Шешімдер / Решения:
```bash
# 1. CocoaPods жаңартыңыз / Обновите CocoaPods
cd ios
pod install --repo-update
cd ..

# 2. iOS Simulator тазалаңыз / Очистите iOS Simulator
xcrun simctl erase all

# 3. Xcode-та сертификаттарды тексеріңіз / Проверьте сертификаты в Xcode
# Xcode -> Preferences -> Accounts

# 4. iOS Deployment Target тексеріңіз / Проверьте iOS Deployment Target
# ios/Runner.xcodeproj -> Runner -> Deployment Info -> iOS Deployment Target: 11.0+
```

---

### 4. 🗄️ SQLite дерекқор қатесі / Ошибка базы данных SQLite

#### Симптомдар / Симптомы:
```
DatabaseException(no such table: courses (code 1 SQLITE_ERROR))
```

#### Шешімдер / Решения:
```bash
# 1. Қосымшаны толық жойып қайта орнатыңыз / Полностью удалите и переустановите приложение
flutter clean
flutter run

# 2. Эмулятордағы деректерді тазалаңыз / Очистите данные в эмуляторе
# Android: Settings -> Apps -> GPA Calculator -> Storage -> Clear Data
# iOS: Delete app from simulator

# 3. Дерекқор миграциясын тексеріңіз / Проверьте миграцию базы данных
# lib/src/services/database_service.dart файлында version нөмірін арттырыңыз
```

---

### 5. 🌍 Локализация қатесі / Ошибка локализации

#### Симптомдар / Симптомы:
```
The following assertion was thrown building MaterialApp:
No MaterialLocalizations found.
```

#### Шешімдер / Решения:
```bash
# 1. Локализация пакеттерін тексеріңіз / Проверьте пакеты локализации
flutter pub deps

# 2. main.dart файлында delegates тексеріңіз / Проверьте delegates в main.dart
localizationsDelegates: [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
]

# 3. .arb файлдарын қайта генерациялаңыз / Регенерируйте .arb файлы
flutter packages pub run build_runner build --delete-conflicting-outputs
```

---

### 6. 📱 Құрылғыда орнатылмайды / Не устанавливается на устройстве

#### Симптомдар / Симптомы:
```
Error: ADB exited with exit code 1
Performing Streamed Install
adb: failed to install app-debug.apk: Failure [INSTALL_FAILED_INSUFFICIENT_STORAGE]
```

#### Шешімдер / Решения:
```bash
# 1. Құрылғыдағы орынды тексеріңіз / Проверьте место на устройстве
adb shell df /data

# 2. USB Debugging қосыңыз / Включите USB Debugging
# Settings -> Developer Options -> USB Debugging

# 3. Құрылғыны қайта жалғаңыз / Переподключите устройство
adb kill-server
adb start-server
adb devices

# 4. APK файлын қолмен орнатыңыз / Установите APK файл вручную
flutter build apk
adb install build/app/outputs/flutter-apk/app-debug.apk
```

---

### 7. 🔧 Provider қатесі / Ошибка Provider

#### Симптомдар / Симптомы:
```
Error: Could not find the correct Provider<CourseProvider> above this Widget
```

#### Шешімдер / Решения:
```dart
// 1. Provider дұрыс орнатылғанын тексеріңіз / Убедитесь, что Provider правильно настроен
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => CourseProvider()),
    // ...
  ],
  child: MyApp(),
)

// 2. Context дұрыс беріліп жатқанын тексеріңіз / Убедитесь, что context передается правильно
Consumer<CourseProvider>(
  builder: (context, courseProvider, child) {
    // ...
  },
)
```

---

## 🛠️ Дамыту ортасын баптау / Настройка среды разработки

### Android Studio баптау / Настройка Android Studio

1. **Flutter плагинін орнатыңыз** / Установите плагин Flutter:
   - File → Settings → Plugins → Flutter

2. **Android SDK орнатыңыз** / Установите Android SDK:
   - Tools → SDK Manager → Android SDK

3. **AVD құрыңыз** / Создайте AVD:
   - Tools → AVD Manager → Create Virtual Device

### VS Code баптау / Настройка VS Code

1. **Кеңейтулерді орнатыңыз** / Установите расширения:
   ```
   - Flutter
   - Dart
   - Flutter Intl
   ```

2. **Параметрлерді баптаңыз** / Настройте параметры:
   ```json
   {
     "dart.flutterSdkPath": "/path/to/flutter",
     "dart.previewFlutterUiGuides": true
   }
   ```

---

## 📊 Өнімділікті оңтайландыру / Оптимизация производительности

### 1. APK өлшемін кішірейту / Уменьшение размера APK

```bash
# 1. ProGuard қосыңыз / Включите ProGuard
# android/app/build.gradle:
buildTypes {
    release {
        minifyEnabled true
        useProguard true
        proguardFiles getDefaultProguardFile('proguard-android.txt'), 'proguard-rules.pro'
    }
}

# 2. Split APK құрыңыз / Создайте Split APK
flutter build apk --split-per-abi

# 3. App Bundle қолданыңыз / Используйте App Bundle
flutter build appbundle
```

### 2. Жадыны оңтайландыру / Оптимизация памяти

```dart
// 1. Dispose методтарын қолданыңыз / Используйте методы dispose
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}

// 2. Const конструкторларын қолданыңыз / Используйте const конструкторы
const Text('Hello World')

// 3. ListView.builder қолданыңыз / Используйте ListView.builder
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(items[index]),
)
```

---

## 🧪 Тестілеу / Тестирование

### Unit тесттер / Unit тесты

```bash
# Барлық тесттерді іске қосу / Запуск всех тестов
flutter test

# Нақты файлды тестілеу / Тестирование конкретного файла
flutter test test/gpa_calculator_test.dart

# Тест қамтуын алу / Получение покрытия тестами
flutter test --coverage
```

### Widget тесттер / Widget тесты

```dart
testWidgets('Course card displays correct information', (WidgetTester tester) async {
  final course = Course(
    name: 'Test Course',
    credits: 3,
    grade: 'A',
    semester: '2024/2025 Fall',
  );

  await tester.pumpWidget(
    MaterialApp(
      home: CourseCard(course: course),
    ),
  );

  expect(find.text('Test Course'), findsOneWidget);
  expect(find.text('3'), findsOneWidget);
  expect(find.text('A'), findsOneWidget);
});
```

### Integration тесттер / Интеграционные тесты

```dart
// test_driver/app_test.dart
import 'package:flutter_driver/flutter_driver.dart';
import 'package:test/test.dart';

void main() {
  group('GPA Calculator App', () {
    FlutterDriver? driver;

    setUpAll(() async {
      driver = await FlutterDriver.connect();
    });

    tearDownAll(() async {
      if (driver != null) {
        driver!.close();
      }
    });

    test('add course flow', () async {
      // Тест сценарийі / Тестовый сценарий
    });
  });
}
```

---

## 🔍 Дебаггинг / Отладка

### Flutter Inspector қолдану / Использование Flutter Inspector

1. **VS Code-та** / В VS Code:
   - Ctrl+Shift+P → "Flutter: Open Widget Inspector"

2. **Android Studio-да** / В Android Studio:
   - View → Tool Windows → Flutter Inspector

### Логтарды көру / Просмотр логов

```bash
# Барлық логтар / Все логи
flutter logs

# Нақты құрылғы / Конкретное устройство
flutter logs -d <device-id>

# Фильтрлеу / Фильтрация
flutter logs | grep "ERROR"
```

### Performance профилирование / Профилирование производительности

```bash
# Performance overlay қосу / Включение performance overlay
flutter run --profile

# Memory usage көру / Просмотр использования памяти
flutter run --profile --trace-startup
```

---

## 📚 Пайдалы командалар / Полезные команды

### Flutter командалары / Команды Flutter

```bash
# Жоба туралы ақпарат / Информация о проекте
flutter analyze
flutter doctor -v
flutter devices

# Тәуелділіктер / Зависимости
flutter pub deps
flutter pub outdated
flutter pub upgrade

# Құру / Сборка
flutter build apk --release
flutter build ios --release
flutter build web

# Тазалау / Очистка
flutter clean
flutter pub cache clean
```

### Git командалары / Команды Git

```bash
# Жоба клондау / Клонирование проекта
git clone <repository-url>
cd gpa_calculator

# Өзгерістерді сақтау / Сохранение изменений
git add .
git commit -m "Add new feature"
git push origin main

# Branch жұмысы / Работа с ветками
git checkout -b feature/new-feature
git merge feature/new-feature
```

---

## 🎯 Жиі қойылатын сұрақтар / Часто задаваемые вопросы

### ❓ GPA қалай есептеледі? / Как рассчитывается GPA?

**Жауап / Ответ:**
```
GPA = (Σ(grade_points × credits)) / Σ(credits)

Мысал / Пример:
- Математика: A (4.0) × 3 кредит = 12.0
- Физика: B (3.0) × 4 кредит = 12.0
- Химия: A- (3.7) × 2 кредит = 7.4
Жалпы / Итого: (12.0 + 12.0 + 7.4) / (3 + 4 + 2) = 31.4 / 9 = 3.49
```

### ❓ Деректерді қалай сақтауға болады? / Как сохранить данные?

**Жауап / Ответ:**
1. **Автоматты сақтау** / Автоматическое сохранение: Барлық деректер SQLite дерекқорында автоматты сақталады
2. **Экспорт** / Экспорт: Settings → Import/Export → Export JSON/CSV
3. **Резервтік көшірме** / Резервная копия: Settings → Import/Export → Create Backup

### ❓ Тілді қалай өзгертуге болады? / Как изменить язык?

**Жауап / Ответ:**
1. Settings → Language Settings → Select Language
2. Немесе / Или: Жүйелік тілді өзгертіңіз / Измените системный язык

### ❓ Тақырыпты қалай өзгертуге болады? / Как изменить тему?

**Жауап / Ответ:**
Settings → Theme Settings → Light/Dark/System

### ❓ Курсты қалай жоюға болады? / Как удалить курс?

**Жауап / Ответ:**
1. Курс карточкасын басыңыз / Нажмите на карточку курса
2. "Жою" / "Удалить" батырмасын басыңыз
3. Растаңыз / Подтвердите

### ❓ Семестрлерді қалай басқаруға болады? / Как управлять семестрами?

**Жауап / Ответ:**
- Семестрлер автоматты құрылады курс қосқан кезде / Семестры создаются автоматически при добавлении курса
- Басты экранда семестр таңдағышын қолданыңыз / Используйте селектор семестра на главном экране

---

## 🆘 Көмек алу / Получение помощи

### 📞 Техникалық қолдау / Техническая поддержка

1. **GitHub Issues**: [Repository Issues](https://github.com/your-repo/issues)
2. **Documentation**: [Flutter Docs](https://docs.flutter.dev/)
3. **Community**: [Flutter Community](https://flutter.dev/community)

### 📝 Баг туралы хабарлау / Сообщение об ошибке

Issue ашқан кезде мына ақпаратты қосыңыз / При создании Issue включите следующую информацию:

```
**Сипаттама / Описание:**
Қате туралы қысқаша сипаттама / Краткое описание ошибки

**Қайталау қадамдары / Шаги воспроизведения:**
1. ...
2. ...
3. ...

**Күтілетін нәтиже / Ожидаемый результат:**
Не болуы керек еді / Что должно было произойти

**Нақты нәтиже / Фактический результат:**
Не болды / Что произошло на самом деле

**Жүйе ақпараты / Информация о системе:**
- Flutter version: `flutter --version`
- Dart version: 
- OS: Windows/macOS/Linux
- Device: Android/iOS/Web

**Қосымша ақпарат / Дополнительная информация:**
Скриншоттар, логтар, т.б. / Скриншоты, логи и т.д.
```

---

**Сәтті дамыту! / Удачной разработки! 🚀**
