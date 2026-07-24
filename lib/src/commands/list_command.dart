import 'dart:io';
import 'package:args/command_runner.dart';

class ListCommand extends Command<void> {
  @override
  final String name = 'list';

  @override
  final String description = 'List available architecture templates and state management choices.';

  @override
  void run() {
    stdout.writeln('⚡ DevForge Flutter Boilerplate Templates:\n');
    stdout.writeln('📱 Architecture:');
    stdout.writeln('  • clean (Clean Architecture: data / domain / presentation per feature)');
    stdout.writeln('\n🧠 State Management Options (--state):');
    stdout.writeln('  • provider  - Simple & lightweight state management (Default)');
    stdout.writeln('  • riverpod  - Compile-safe reactive state management');
    stdout.writeln('  • bloc      - Event-driven state management');
    stdout.writeln('  • vanilla   - Pure Flutter setState/ValueNotifier');
    stdout.writeln('\n🛠️ Usage Example:');
    stdout.writeln('  flutter_boilerplate create -n my_app -s riverpod --org com.mycompany');
  }
}
