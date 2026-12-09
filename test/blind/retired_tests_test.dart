import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the retired build test file is gone', () {
    final f = File('test/blind/build_test.dart');
    expect(f.existsSync(), isFalse,
        reason: 'expected test/blind/build_test.dart to be deleted, '
            'but it still exists');
  });
}
