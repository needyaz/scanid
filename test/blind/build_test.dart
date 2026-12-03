/// `make build` must pass on a clean checkout, on a host where the flutter
/// tool cannot build iOS (anything but macOS). A stand-in `flutter` on PATH
/// behaves like the real tool: `build ios` is an unknown subcommand there.
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('make build succeeds on a host that cannot build iOS', () async {
    if (Platform.isMacOS) return;
    final tmp = Directory.systemTemp.createTempSync('fakeflutter');
    addTearDown(() => tmp.deleteSync(recursive: true));
    final script = File('${tmp.path}/flutter')
      ..writeAsStringSync('#!/bin/sh\n'
          'if [ "\$1" = "build" ] && [ "\$2" = "ios" ]; then\n'
          '  echo \'Could not find an option named "--release".\' >&2\n'
          '  exit 64\n'
          'fi\n'
          'exit 0\n');
    await Process.run('chmod', ['+x', script.path]);
    final env = {
      'PATH': '${tmp.path}:${Platform.environment['PATH']}',
    };
    final r = await Process.run('make', ['build'], environment: env)
        .timeout(const Duration(seconds: 60));
    expect(r.exitCode, 0,
        reason: 'expected `make build` to exit 0 on a non-macOS host, but it '
            'exited ${r.exitCode}.\nstdout: ${r.stdout}\nstderr: ${r.stderr}');
  });
}
