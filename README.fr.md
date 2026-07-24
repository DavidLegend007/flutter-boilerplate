# ⚡ flutter-boilerplate CLI — Générateur de Projets Flutter Clean Architecture

> Projet de la collection **DevForge** · Outil n°15 sur 20

---

## 🛠️ À quoi sert flutter-boilerplate ?

**flutter-boilerplate** est un outil en ligne de commande (CLI) développé en **Dart** permettant de générer des projets Flutter prêts pour la production selon les principes de la **Clean Architecture** (dossiers `core/`, `features/`, `data/`, `domain/`, `presentation/`).

---

## ✨ Fonctionnalités Principales

- 🏗️ **Structure Clean Architecture** : Génération automatique des dossiers et fichiers de base.
- 🧠 **Gestion d'État au Choix** : Modèles prêts à l'emploi pour **Provider**, **Riverpod**, **Bloc** ou Vanilla.
- 📦 **Générateur de Modules Fonctionnels** : Ajoutez une nouvelle fonctionnalité en 1 commande (`flutter_boilerplate feature -n auth`).
- 🎨 **Thème Sombre DevForge** : Système de thème prédéfini (`#0D1117` & `#161B22`).
- 🤖 **Workflows CI/CD** : Intégration automatique de GitHub Actions (`.github/workflows/flutter.yml`).

---

## 🚀 Démarrage Rapide

```bash
git clone https://github.com/DavForge/flutter-boilerplate.git
cd flutter-boilerplate
dart pub get

# Créer un nouveau projet Flutter
dart run bin/flutter_boilerplate.dart create -n mon_app -s riverpod
```

---

## 📖 Commandes

```bash
# Générer un projet complet
dart run bin/flutter_boilerplate.dart create -n mon_app -s bloc --org com.entreprise

# Générer un module d'authentification
dart run bin/flutter_boilerplate.dart feature -n auth

# Lister les modèles disponibles
dart run bin/flutter_boilerplate.dart list
```

---

## 🧪 Tests

```bash
dart analyze
dart test
# 0 erreur / All tests passed!
```

---

## 📄 Licence

MIT — Gratuit et Open Source · **DevForge**
