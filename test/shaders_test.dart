import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';

void main() {
  final shaders = RegExp(r'assets/shaders/\S+\.frag').allMatches(File('pubspec.yaml').readAsStringSync());

  for (final path in shaders.map((m) => m[0]!)) {
    testWidgets('$path also compiles on Skia, which draws the self-hosted web', (tester) async {
      await tester.runAsync(() async {
        final program = await ui.FragmentProgram.fromAsset(path);
        program.fragmentShader().dispose();
      });
      expect(tester.takeException(), isNull);
    });
  }
}
