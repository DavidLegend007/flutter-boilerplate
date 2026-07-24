import 'dart:io';
import 'package:flutter_boilerplate/flutter_boilerplate.dart';

void main(List<String> arguments) async {
  final runner = FlutterBoilerplateRunner();
  try {
    await runner.run(arguments);
  } catch (e) {
    stderr.writeln('❌ Error: $e');
    exit(1);
  }
}
