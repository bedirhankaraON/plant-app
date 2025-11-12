flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart run easy_localization:generate -S assets/translations -O lib/core/localization -o locale_keys.g.dart -f keys