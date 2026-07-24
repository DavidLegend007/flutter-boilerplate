<div align="center">
  <h1>⚡ flutter-boilerplate CLI</h1>
  <p><strong>Production-ready Flutter Clean Architecture & Feature module CLI scaffolding tool.</strong></p>

  ![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?style=flat-square&logo=dart)
  ![Flutter](https://img.shields.io/badge/Flutter-Clean_Architecture-blue?style=flat-square&logo=flutter)
  ![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)
  ![DevForge](https://img.shields.io/badge/DevForge-Project_15-58A6FF?style=flat-square)
</div>

---

## ✨ Features

- 🏗️ **Clean Architecture Scaffolding**: Automatically creates structured project trees (`core/`, `features/`, `data/`, `domain/`, `presentation/`).
- 🧠 **State Management Options**: Scaffolds templates for **Provider**, **Riverpod**, **Bloc**, or Vanilla Flutter.
- 📦 **Feature Generator**: Add new feature modules instantly (`flutter_boilerplate feature -n auth`) with entity and page templates.
- 🎨 **DevForge Dark Theme**: Includes pre-configured DevForge `#0D1117` & `#161B22` theme system.
- 🤖 **CI/CD Integration**: Generates GitHub Actions workflow (`.github/workflows/flutter.yml`).

---

## 🚀 Quick Start

```bash
git clone https://github.com/DavForge/flutter-boilerplate.git
cd flutter-boilerplate
dart pub get

# Activate CLI globally or run locally
dart run bin/flutter_boilerplate.dart create -n my_app -s riverpod --org com.mycompany
```

---

## 📖 Subcommands

### 1. `create` — Scaffold a new project

```bash
dart run bin/flutter_boilerplate.dart create [options]

Options:
  -n, --name         Project name (default: "my_flutter_app")
      --org          Organization identifier (default: "com.devforge")
  -s, --state        State management (provider, riverpod, bloc, vanilla)
  -o, --output       Output path (default: current directory)
      --[no-]ci      Generate GitHub Actions workflow
      --[no-]theme   Include DevForge dark theme system
```

### 2. `feature` — Generate a feature module

```bash
dart run bin/flutter_boilerplate.dart feature -n auth
```

Creates:
- `lib/features/auth/domain/entities/auth_entity.dart`
- `lib/features/auth/presentation/pages/auth_page.dart`
- Directory structure for data models, repositories, and usecases.

### 3. `list` — List available templates

```bash
dart run bin/flutter_boilerplate.dart list
```

---

## 🧪 Tests

```bash
dart analyze
dart test
# All tests passed!
```

---

## 📄 License

MIT — DevForge · Open Source Collection
