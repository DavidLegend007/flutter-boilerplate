import 'dart:io';
import 'package:args/command_runner.dart';
import '../generators/project_generator.dart';

class CreateCommand extends Command<void> {
  @override
  final String name = 'create';

  @override
  final String description = 'Scaffold a new Clean Architecture Flutter project.';

  CreateCommand() {
    argParser
      ..addOption('name', abbr: 'n', help: 'Project name (e.g. my_flutter_app)', defaultsTo: 'my_flutter_app')
      ..addOption('org', help: 'Organization identifier', defaultsTo: 'com.devforge')
      ..addOption('output', abbr: 'o', help: 'Output directory', defaultsTo: '.')
      ..addOption('state', abbr: 's', help: 'State management template (provider, riverpod, bloc, vanilla)', defaultsTo: 'provider')
      ..addFlag('ci', help: 'Generate GitHub Actions CI workflow', defaultsTo: true)
      ..addFlag('theme', help: 'Include DevForge dark theme template', defaultsTo: true);
  }

  @override
  void run() {
    final projectName = argResults?['name'] as String;
    final org = argResults?['org'] as String;
    final outputDir = argResults?['output'] as String;
    final state = argResults?['state'] as String;
    final ci = argResults?['ci'] as bool;
    final theme = argResults?['theme'] as bool;

    final targetPath = outputDir == '.' ? '${Directory.current.path}/$projectName' : outputDir;

    stdout.writeln('🚀 Generating Flutter project "$projectName"...');
    stdout.writeln('   • Architecture: Clean Architecture');
    stdout.writeln('   • State Management: $state');
    stdout.writeln('   • Organization: $org');
    stdout.writeln('   • Output: $targetPath');

    ProjectGenerator.createCleanArchitectureProject(
      targetDir: targetPath,
      name: projectName,
      org: org,
      stateManagement: state,
      includeCi: ci,
      includeTheme: theme,
    );

    stdout.writeln('\n✅ Project "$projectName" successfully scaffolded!');
    stdout.writeln('👉 Run: cd $projectName && flutter pub get');
  }
}
