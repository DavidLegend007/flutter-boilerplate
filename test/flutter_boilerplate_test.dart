import 'dart:io';
import 'package:flutter_boilerplate/flutter_boilerplate.dart';
import 'package:test/test.dart';

void main() {
  group('FlutterBoilerplate Generator', () {
    late Directory tempDir;

    setUp(() {
      tempDir = Directory.systemTemp.createTempSync('fb_test_');
    });

    tearDown(() {
      if (tempDir.existsSync()) {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('creates clean architecture project structure', () {
      ProjectGenerator.createCleanArchitectureProject(
        targetDir: tempDir.path,
        name: 'sample_app',
        org: 'com.devforge',
        stateManagement: 'provider',
        includeCi: true,
        includeTheme: true,
      );

      expect(File('${tempDir.path}/pubspec.yaml').existsSync(), isTrue);
      expect(File('${tempDir.path}/lib/main.dart').existsSync(), isTrue);
      expect(File('${tempDir.path}/lib/core/theme/app_theme.dart').existsSync(), isTrue);
      expect(File('${tempDir.path}/.github/workflows/flutter.yml').existsSync(), isTrue);
      expect(Directory('${tempDir.path}/lib/features/home/presentation/pages').existsSync(), isTrue);
    });

    test('generates new feature module structure', () {
      ProjectGenerator.generateFeatureModule(
        targetDir: tempDir.path,
        featureName: 'auth',
      );

      expect(File('${tempDir.path}/lib/features/auth/domain/entities/auth_entity.dart').existsSync(), isTrue);
      expect(File('${tempDir.path}/lib/features/auth/presentation/pages/auth_page.dart').existsSync(), isTrue);
    });

    test('runner executes list command without throwing', () async {
      final runner = FlutterBoilerplateRunner();
      expect(() => runner.run(['list']), returnsNormally);
    });
  });
}
