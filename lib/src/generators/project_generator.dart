import 'dart:io';

class ProjectGenerator {
  static void createCleanArchitectureProject({
    required String targetDir,
    required String name,
    required String org,
    required String stateManagement,
    required bool includeCi,
    required bool includeTheme,
  }) {
    final root = Directory(targetDir);
    if (!root.existsSync()) {
      root.createSync(recursive: true);
    }

    // 1. Directory Structure
    final dirs = [
      'lib/core/constants',
      'lib/core/theme',
      'lib/core/utils',
      'lib/core/widgets',
      'lib/features/home/data/models',
      'lib/features/home/data/repositories',
      'lib/features/home/domain/entities',
      'lib/features/home/domain/repositories',
      'lib/features/home/domain/usecases',
      'lib/features/home/presentation/pages',
      'lib/features/home/presentation/widgets',
      if (includeCi) '.github/workflows',
      'test/features/home',
    ];

    for (final d in dirs) {
      Directory('$targetDir/$d').createSync(recursive: true);
    }

    // 2. File Generation
    _writeFile('$targetDir/pubspec.yaml', _generatePubspec(name, org, stateManagement));
    _writeFile('$targetDir/lib/main.dart', _generateMain(name, stateManagement, includeTheme));
    _writeFile('$targetDir/lib/core/constants/app_constants.dart', _generateAppConstants(name));
    
    if (includeTheme) {
      _writeFile('$targetDir/lib/core/theme/app_theme.dart', _generateAppTheme());
    }

    _writeFile('$targetDir/lib/features/home/presentation/pages/home_page.dart', _generateHomePage(name, stateManagement));
    
    if (includeCi) {
      _writeFile('$targetDir/.github/workflows/flutter.yml', _generateGithubWorkflow());
    }

    _writeFile('$targetDir/README.md', _generateReadme(name, org, stateManagement));
  }

  static void generateFeatureModule({
    required String targetDir,
    required String featureName,
  }) {
    final base = '$targetDir/lib/features/$featureName';
    final dirs = [
      '$base/data/models',
      '$base/data/repositories',
      '$base/domain/entities',
      '$base/domain/repositories',
      '$base/domain/usecases',
      '$base/presentation/pages',
      '$base/presentation/widgets',
    ];

    for (final d in dirs) {
      Directory(d).createSync(recursive: true);
    }

    final capitalized = featureName[0].toUpperCase() + featureName.substring(1);

    // Entity
    _writeFile('$base/domain/entities/${featureName}_entity.dart', '''
class ${capitalized}Entity {
  final String id;
  final String title;

  const ${capitalized}Entity({required this.id, required this.title});
}
''');

    // Page
    _writeFile('$base/presentation/pages/${featureName}_page.dart', '''
import 'package:flutter/material.dart';

class ${capitalized}Page extends StatelessWidget {
  const ${capitalized}Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('$capitalized')),
      body: Center(child: Text('$capitalized Feature Module')),
    );
  }
}
''');
  }

  static void _writeFile(String path, String content) {
    File(path).writeAsStringSync('${content.trim()}\n');
  }

  static String _generatePubspec(String name, String org, String state) {
    String stateDep = '';
    if (state == 'riverpod') {
      stateDep = '  flutter_riverpod: ^2.5.1';
    } else if (state == 'bloc') {
      stateDep = '  flutter_bloc: ^8.1.4';
    } else if (state == 'provider') {
      stateDep = '  provider: ^6.1.2';
    }

    return '''
name: $name
description: "A new Flutter project generated with DevForge flutter-boilerplate"
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
$stateDep

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0

flutter:
  uses-material-design: true
''';
  }

  static String _generateMain(String name, String state, bool theme) {
    final title = name.replaceAll('_', ' ');
    final capitalized = title[0].toUpperCase() + title.substring(1);

    return '''
import 'package:flutter/material.dart';
import 'features/home/presentation/pages/home_page.dart';
${theme ? "import 'core/theme/app_theme.dart';" : ""}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '$capitalized',
      debugShowCheckedModeBanner: false,
      ${theme ? "theme: AppTheme.darkTheme," : "theme: ThemeData.dark(),"}
      home: const HomePage(),
    );
  }
}
''';
  }

  static String _generateAppConstants(String name) {
    return '''
class AppConstants {
  static const String appName = '$name';
  static const String appVersion = '1.0.0';
}
''';
  }

  static String _generateAppTheme() {
    return '''
import 'package:flutter/material.dart';

class AppTheme {
  static const Color bgDark = Color(0xFF0D1117);
  static const Color bgCard = Color(0xFF161B22);
  static const Color accentBlue = Color(0xFF58A6FF);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bgDark,
      colorScheme: const ColorScheme.dark(
        primary: accentBlue,
        surface: bgCard,
      ),
    );
  }
}
''';
  }

  static String _generateHomePage(String name, String state) {
    return '''
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('$name'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.rocket_launch, size: 64, color: Color(0xFF58A6FF)),
            SizedBox(height: 16),
            Text(
              'Welcome to $name!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Scaffolded with DevForge Clean Architecture'),
          ],
        ),
      ),
    );
  }
}
''';
  }

  static String _generateGithubWorkflow() {
    return '''
name: Flutter CI

on:
  push:
    branches: [ main, master ]
  pull_request:
    branches: [ main, master ]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          channel: 'stable'
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
''';
  }

  static String _generateReadme(String name, String org, String state) {
    return '''
# $name

> Generated with DevForge `flutter-boilerplate` CLI (Project #15)

## 📁 Architecture Overview

This project uses **Clean Architecture** organized by feature modules:

```text
lib/
├── core/                  # Shared utilities, theme, and constants
│   ├── constants/
│   └── theme/
└── features/              # Feature modules
    └── home/
        ├── data/          # Models & Repositories implementation
        ├── domain/        # Entities, Interfaces, UseCases
        └── presentation/  # UI Widgets & Controllers
```

## 🚀 Running the App

```bash
flutter pub get
flutter run
```
''';
  }
}
