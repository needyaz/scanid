import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a failing build lane prints a FAIL: line', () {
    final r = Process.runSync('make', ['build', 'LANES=no-such-lane']);
    expect(r.exitCode, isNot(0));
    final out = '${r.stdout}\n${r.stderr}';
    expect(out.split('\n').any((l) => l.startsWith('FAIL:')), isTrue,
        reason: out);
  });
}
