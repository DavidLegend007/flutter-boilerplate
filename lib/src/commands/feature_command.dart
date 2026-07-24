import 'dart:io';
import 'package:args/command_runner.dart';
import '../generators/project_generator.dart';

class FeatureCommand extends Command<void> {
  @override
  final String name = 'feature';

  @override
  final String description = 'Generate a new Clean Architecture feature module.';

  FeatureCommand() {
    argParser
      ..addOption('name', abbr: 'n', help: 'Feature module name (e.g. auth, profile, settings)', mandatory: true)
      ..addOption('path', abbr: 'p', help: 'Project root path', defaultsTo: '.');
  }

  @override
  void run() {
    final featureName = argResults?['name'] as String;
    final projectPath = argResults?['path'] as String;

    stdout.writeln('📦 Generating feature module "$featureName"...');

    ProjectGenerator.generateFeatureModule(
      targetDir: projectPath,
      featureName: featureName.toLowerCase(),
    );

    stdout.writeln('✅ Feature "$featureName" module generated at lib/features/$featureName!');
  }
}
