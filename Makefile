bootstrap:
	flutter pub get
	dart run build_runner build

generate:
	dart run build_runner build

check:
	dart format --output=none --set-exit-if-changed lib test
	flutter analyze
	flutter test

run:
	flutter run
