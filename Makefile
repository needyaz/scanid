# The same checks CI runs (.github/workflows/ci.yml), as make targets.
.PHONY: analyze test build build-ios build-android

## The example app builds: LANES picks which (default: Android, plus iOS where
## Xcode exists, as flutter only offers the ios build on macOS)
LANES ?= build-android $(if $(filter Darwin,$(shell uname -s)),build-ios)
build:
	@for l in $(LANES); do $(MAKE) --no-print-directory $$l || { echo "FAIL: $$l"; exit 1; }; done

## flutter analyze
analyze:
	flutter pub get || { echo "FAIL: flutter pub get"; exit 1; }
	flutter analyze || { echo "FAIL: flutter analyze"; exit 1; }

## flutter test
test:
	flutter pub get || { echo "FAIL: flutter pub get"; exit 1; }
	flutter test || { echo "FAIL: flutter test"; exit 1; }

## The example app's iOS release build, unsigned (macOS)
build-ios:
	cd example && flutter pub get && flutter build ios --release --no-codesign || { echo "FAIL: build-ios"; exit 1; }

## The example app's Android debug build
build-android:
	cd example && flutter pub get && flutter build apk --debug || { echo "FAIL: build-android"; exit 1; }
