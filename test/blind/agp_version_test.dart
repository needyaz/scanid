import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

String read(String p) => File(p).readAsStringSync();

void main() {
  const gradleFiles = [
    'android/build.gradle.kts',
    'example/android/settings.gradle.kts',
    'example/android/app/build.gradle.kts',
  ];

  test('Android Gradle Plugin is 9.1.1 exactly', () {
    expect(read('android/build.gradle.kts'),
        contains('com.android.tools.build:gradle:9.1.1'));
    expect(read('example/android/settings.gradle.kts'),
        contains('"com.android.application") version "9.1.1"'));
    for (final f in gradleFiles) {
      expect(read(f), isNot(contains('8.13.0')), reason: f);
      expect(read(f), isNot(contains('9.3.')), reason: f);
    }
  });

  test('gradle wrapper stays at 9.3.1', () {
    expect(read('example/android/gradle/wrapper/gradle-wrapper.properties'),
        contains('gradle-9.3.1-'));
  });

  test('scripts use the AGP 9 DSL', () {
    for (final f in gradleFiles) {
      final s = read(f);
      expect(s, isNot(contains('kotlinOptions')), reason: f);
      expect(s, isNot(contains('BaseAppModuleExtension')), reason: f);
      expect(s, isNot(contains('kotlin-android')), reason: f);
      expect(s, isNot(contains('org.jetbrains.kotlin.android')), reason: f);
    }
    final lib = read('android/build.gradle.kts');
    expect(lib, contains('LibraryExtension'));
    expect(lib, contains('compilerOptions'));
    final app = read('example/android/app/build.gradle.kts');
    expect(app, contains('ApplicationExtension'));
    expect(app, contains('compilerOptions'));
  });
}
