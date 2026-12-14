import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('no GitHub Actions workflows remain', () {
    final dir = Directory('.github/workflows');
    final files = dir.existsSync()
        ? dir.listSync(recursive: true).whereType<File>().toList()
        : <File>[];
    expect(files, isEmpty);
  });

  test('Makefile does not point at a removed workflow', () {
    expect(File('Makefile').readAsStringSync(),
        isNot(contains('.github/workflows')));
  });
}
