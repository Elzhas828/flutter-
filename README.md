# 🎓 GPA Calculator / GPA есептейтін мобильді қосымша

Мобильное приложение для расчёта среднего балла (GPA) с поддержкой двух языков: русского и казахского.

*GPA есептейтін мобильді қосымша орыс және қазақ тілдерін қолдайды.*

## 📱 Мүмкіндіктер / Возможности

### 🌟 Негізгі функциялар / Основные функции
- ✅ **Курстарды басқару** / Управление курсами (добавление, редактирование, удаление)
- ✅ **GPA есептеу** / Расчёт GPA (текущий и общий)
- ✅ **Семестрлер бойынша бөлу** / Разделение по семестрам
- ✅ **Статистика және аналитика** / Статистика и аналитика
- ✅ **Импорт/Экспорт деректер** / Импорт/Экспорт данных (JSON, CSV)
- ✅ **Резервтік көшірме** / Резервное копирование

### 🎨 Пользовательский интерфейс / Пайдаланушы интерфейсі
- 🌙 **Тақырып ауыстыру** / Переключение темы (светлая/тёмная/системная)
- 🌍 **Екі тілді қолдау** / Двуязычная поддержка (Русский/Қазақша)
- 📱 **Material Design 3** / Заманауи дизайн
- 🔄 **Адаптивті интерфейс** / Адаптивный интерфейс

### 📊 Баға жүйесі / Система оценок
| Баға / Оценка | Ұпай / Баллы | Сипаттама / Описание |
|---------------|--------------|----------------------|
| A | 4.0 | Өте жақсы / Отлично |
| A- | 3.7 | Өте жақсы / Отлично |
| B+ | 3.3 | Жақсы / Хорошо |
| B | 3.0 | Жақсы / Хорошо |
| B- | 2.7 | Жақсы / Хорошо |
| C+ | 2.3 | Қанағаттанарлық / Удовлетворительно |
| C | 2.0 | Қанағаттанарлық / Удовлетворительно |
| D | 1.0 | Қанағаттанарлықсыз / Неудовлетворительно |
| F | 0.0 | Қанағаттанарлықсыз / Неудовлетворительно |

## 🚀 Орнату және іске қосу / Установка и запуск

### 📋 Талаптар / Требования

1. **Flutter SDK** (нұсқа ≥ 3.10.0)
2. **Dart SDK** (нұсқа ≥ 3.0.0)
3. **Android Studio** немесе **VS Code**
4. **Android SDK** (Android үшін)
5. **Xcode** (iOS үшін, тек macOS)

### 🔧 Flutter SDK орнату / Установка Flutter SDK

#### Windows:
```bash
# 1. Flutter жүктеп алыңыз / Скачайте Flutter
# https://docs.flutter.dev/get-started/install/windows

# 2. PATH-қа қосыңыз / Добавьте в PATH
# C:\flutter\bin

# 3. Тексеріңіз / Проверьте
flutter doctor
```

#### macOS:
```bash
# Homebrew арқылы / Через Homebrew
brew install flutter

# немесе / или
# https://docs.flutter.dev/get-started/install/macos
```

#### Linux:
```bash
# Snap арқылы / Через Snap
sudo snap install flutter --classic

# немесе / или
# https://docs.flutter.dev/get-started/install/linux
```

### ✅ Жүйені тексеру / Проверка системы

```bash
flutter doctor -v
flutter --version
```

Барлық компоненттер дұрыс орнатылғанын тексеріңіз / Убедитесь, что все компоненты установлены правильно.

### 📦 Жобаны орнату / Установка проекта

1. **Репозиторийді клондау** / Клонирование репозитория:
```bash
git clone <repository-url>
cd gpa_calculator
```

2. **Тәуелділіктерді орнату** / Установка зависимостей:
```bash
flutter pub get
```

3. **Кодты генерациялау** / Генерация кода (егер қажет болса):
```bash
flutter packages pub run build_runner build
```

### 🏃‍♂️ Қосымшаны іске қосу / Запуск приложения

#### Дамыту режимінде / В режиме разработки:
```bash
flutter run
```

#### Нақты құрылғыда / На реальном устройстве:
```bash
# Android
flutter run -d <device-id>

# iOS (тек macOS)
flutter run -d <ios-device-id>
```

#### Эмуляторда / В эмуляторе:
```bash
# Android эмулятор
flutter emulators --launch <emulator-id>
flutter run

# iOS симулятор (тек macOS)
open -a Simulator
flutter run
```

### 📱 APK құру / Сборка APK

#### Debug APK:
```bash
flutter build apk --debug
```

#### Release APK:
```bash
flutter build apk --release
```

Файл орналасуы / Расположение файла: `build/app/outputs/flutter-apk/app-release.apk`

#### App Bundle (Google Play үшін):
```bash
flutter build appbundle --release
```

### 🍎 iOS құру / Сборка iOS

```bash
# iOS құру (тек macOS)
flutter build ios --release

# IPA файлы үшін Xcode қолданыңыз
# Для IPA файла используйте Xcode
```

## 📁 Жоба құрылымы / Структура проекта

```
gpa_calculator/
├── android/                    # Android платформасы
├── ios/                       # iOS платформасы  
├── lib/
│   ├── main.dart             # Негізгі файл
│   └── src/
│       ├── models/           # Деректер моделдері
│       ├── providers/        # State management
│       ├── services/         # Қызметтер (БД, импорт/экспорт)
│       ├── screens/          # Экрандар
│       ├── widgets/          # Виджеттер
│       ├── l10n/            # Локализация
│       └── utils/           # Утилиттер
├── assets/
│   ├── icons/               # Иконкалар
│   └── lang/               # Тіл файлдары (.arb)
├── test/                   # Тесттер
├── pubspec.yaml           # Тәуелділіктер
└── README.md             # Бұл файл
```

## 🔧 Конфигурация / Баптау

### 📱 Android конфигурациясы

`android/app/build.gradle` файлында:
```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        minSdkVersion 21
        targetSdkVersion 34
    }
}
```

### 🍎 iOS конфигурациясы

`ios/Runner/Info.plist` файлында:
```xml
<key>CFBundleDisplayName</key>
<string>GPA Calculator</string>
<key>CFBundleIdentifier</key>
<string>com.example.gpaCalculator</string>
```

### 🌍 Локализация баптау / Настройка локализации

`pubspec.yaml` файлында:
```yaml
flutter:
  generate: true
  
flutter_intl:
  enabled: true
  class_name: S
  main_locale: ru
  arb_dir: assets/lang
  output_dir: lib/src/l10n
```

## 🗄️ Дерекқор / База данных

Қосымша **SQLite** дерекқорын қолданады / Приложение использует базу данных **SQLite**:

### Кестелер / Таблицы:

#### `courses` кестесі:
```sql
CREATE TABLE courses (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    credits INTEGER NOT NULL,
    grade TEXT NOT NULL,
    semester TEXT NOT NULL,
    created_at TEXT NOT NULL
);
```

### Деректерді басқару / Управление данными:
- ✅ Курстарды қосу/өңдеу/жою / Добавление/редактирование/удаление курсов
- ✅ Семестрлер бойынша іздеу / Поиск по семестрам  
- ✅ GPA есептеу / Расчёт GPA
- ✅ Статистика алу / Получение статистики

## 📊 Импорт/Экспорт

### Қолдау көрсетілетін форматтар / Поддерживаемые форматы:

#### JSON экспорт/импорт:
```json
{
  "app_name": "GPA Calculator",
  "version": "1.0.0",
  "export_date": "2024-10-08T14:11:45.000Z",
  "courses": [
    {
      "name": "Математика",
      "credits": 3,
      "grade": "A",
      "semester": "2024/2025 Күз",
      "created_at": "2024-10-08T14:11:45.000Z"
    }
  ]
}
```

#### CSV экспорт:
```csv
Курс атауы,Кредиттер,Баға,Семестр,Құрылған күні
"Математика",3,"A","2024/2025 Күз","2024-10-08T14:11:45.000Z"
```

## 🧪 Тестілеу / Тестирование

### Unit тесттерді іске қосу / Запуск unit тестов:
```bash
flutter test
```

### Widget тесттері / Виджет тесты:
```bash
flutter test test/widget_test.dart
```

### Integration тесттері / Интеграционные тесты:
```bash
flutter drive --target=test_driver/app.dart
```

### Тест қамту / Покрытие тестами:
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

## 🛠️ Қолданылған технологиялар / Используемые технологии

- **Flutter** 3.10+ - UI фреймворк
- **Dart** 3.0+ - Программалау тілі
- **Provider** - State management
- **SQLite** - Жергілікті дерекқор
- **SharedPreferences** - Параметрлерді сақтау
- **Material Design 3** - Дизайн жүйесі
- **Intl** - Интернационализация

### Пакеттер / Пакеты:
```yaml
dependencies:
  provider: ^6.1.1
  sqflite: ^2.3.0
  path_provider: ^2.1.1
  intl: ^0.18.1
  shared_preferences: ^2.2.2
  file_picker: ^6.1.1
```

## 🐛 Жиі кездесетін қателер / Частые ошибки

### 1. `pub get` қатесі / Ошибка pub get
```bash
# Шешім / Решение:
flutter clean
flutter pub get
```

### 2. Gradle қатесі / Ошибка Gradle
```bash
# Android Studio-да Gradle Sync жасаңыз
# В Android Studio выполните Gradle Sync

# немесе / или
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### 3. Локализация қатесі / Ошибка локализации
```bash
# Генерацияны қайталаңыз / Повторите генерацию
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### 4. SQLite қатесі / Ошибка SQLite
```bash
# Қосымшаны қайта орнатыңыз / Переустановите приложение
flutter clean
flutter run
```

### 5. Assets табылмады / Assets не найдены
```bash
# pubspec.yaml файлында жолдарды тексеріңіз
# Проверьте пути в файле pubspec.yaml

assets:
  - assets/icons/
  - assets/lang/
```

### 6. iOS құру қатесі / Ошибка сборки iOS
```bash
# Xcode-та сертификаттарды тексеріңіз
# Проверьте сертификаты в Xcode

# Pod файлдарын жаңартыңыз / Обновите Pod файлы
cd ios
pod install
cd ..
```

### 7. Android құрылғыда орнатылмайды / Не устанавливается на Android
```bash
# USB Debugging қосыңыз / Включите USB Debugging
# Developer Options ашыңыз / Откройте Developer Options

adb devices
flutter run
```

## 📚 Қосымша ресурстар / Дополнительные ресурсы

### Документация / Құжаттама:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)
- [Material Design 3](https://m3.material.io/)

### Оқулықтар / Учебники:
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)

### Қауымдастық / Сообщество:
- [Flutter Community](https://flutter.dev/community)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
- [GitHub Discussions](https://github.com/flutter/flutter/discussions)

## 🤝 Үлес қосу / Вклад в проект

1. Fork жасаңыз / Сделайте Fork
2. Feature branch құрыңыз / Создайте feature branch
3. Өзгерістерді commit жасаңыз / Сделайте commit изменений
4. Branch-ті push жасаңыз / Сделайте push branch
5. Pull Request жіберіңіз / Отправьте Pull Request

## 📄 Лицензия / Лицензия

Бұл жоба MIT лицензиясы бойынша таратылады.
*Этот проект распространяется под лицензией MIT.*

## 📞 Байланыс / Контакты

Сұрақтар немесе ұсыныстар болса, Issue ашыңыз немесе Pull Request жіберіңіз.
*При возникновении вопросов или предложений, откройте Issue или отправьте Pull Request.*

---

## 🎯 Болашақ жоспарлар / Планы на будущее

- [ ] 🌐 Бұлтты синхрондау / Облачная синхронизация
- [ ] 📈 Кеңейтілген аналитика / Расширенная аналитика  
- [ ] 🎨 Қосымша темалар / Дополнительные темы
- [ ] 📱 Tablet оңтайландыру / Оптимизация для планшетов
- [ ] 🔔 Ескертулер / Уведомления
- [ ] 📊 Графиктер мен диаграммалар / Графики и диаграммы

---

**Сәтті кодтау! / Удачного кодирования! 🚀**
