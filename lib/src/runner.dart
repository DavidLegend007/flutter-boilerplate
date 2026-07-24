import 'package:args/command_runner.dart';
import 'commands/create_command.dart';
import 'commands/feature_command.dart';
import 'commands/list_command.dart';

class FlutterBoilerplateRunner extends CommandRunner<void> {
  FlutterBoilerplateRunner()
      : super(
          'flutter_boilerplate',
          '⚡ DevForge #15 — CLI generator for production-ready Flutter app boilerplates.',
        ) {
    addCommand(CreateCommand());
    addCommand(FeatureCommand());
    addCommand(ListCommand());
  }
}
