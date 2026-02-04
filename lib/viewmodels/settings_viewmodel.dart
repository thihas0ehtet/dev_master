import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppLanguage {
  english,
  myanmar,
}

enum ProgrammingLanguage {
  flutter,
  swift,
  kotlin,
}

class AppSettings {
  final AppLanguage language;
  final bool isDarkMode;
  final ProgrammingLanguage codeLanguage;

  const AppSettings({
    required this.language,
    required this.isDarkMode,
    required this.codeLanguage,
  });

  AppSettings copyWith({
    AppLanguage? language,
    bool? isDarkMode,
    ProgrammingLanguage? codeLanguage,
  }) {
    return AppSettings(
      language: language ?? this.language,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      codeLanguage: codeLanguage ?? this.codeLanguage,
    );
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, AppSettings>((ref) {
  return SettingsNotifier();
});

class SettingsNotifier extends StateNotifier<AppSettings> {
  SettingsNotifier()
      : super(const AppSettings(
          language: AppLanguage.english,
          isDarkMode: false,
          codeLanguage: ProgrammingLanguage.flutter,
        )) {
    _load();
  }

  static const _languageKey = 'language_code';
  static const _darkModeKey = 'dark_mode';
  static const _codeLanguageKey = 'code_language';

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languageKey) ?? 'en';
    final isDarkMode = prefs.getBool(_darkModeKey) ?? false;
    final codeLanguageCode =
        prefs.getString(_codeLanguageKey) ?? 'flutter';

    state = state.copyWith(
      language: _languageFromCode(languageCode),
      isDarkMode: isDarkMode,
      codeLanguage: _codeLanguageFromCode(codeLanguageCode),
    );
  }

  Future<void> setLanguage(AppLanguage language) async {
    state = state.copyWith(language: language);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_languageKey, _languageToCode(language));
  }

  Future<void> setDarkMode(bool value) async {
    state = state.copyWith(isDarkMode: value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, value);
  }

  Future<void> setCodeLanguage(ProgrammingLanguage language) async {
    state = state.copyWith(codeLanguage: language);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_codeLanguageKey, _codeLanguageToCode(language));
  }

  static AppLanguage _languageFromCode(String code) {
    switch (code) {
      case 'my':
        return AppLanguage.myanmar;
      case 'en':
      default:
        return AppLanguage.english;
    }
  }

  static String _languageToCode(AppLanguage language) {
    switch (language) {
      case AppLanguage.myanmar:
        return 'my';
      case AppLanguage.english:
        return 'en';
    }
  }

  static ProgrammingLanguage _codeLanguageFromCode(String code) {
    switch (code) {
      case 'swift':
        return ProgrammingLanguage.swift;
      case 'kotlin':
        return ProgrammingLanguage.kotlin;
      case 'flutter':
      default:
        return ProgrammingLanguage.flutter;
    }
  }

  static String _codeLanguageToCode(ProgrammingLanguage language) {
    switch (language) {
      case ProgrammingLanguage.swift:
        return 'swift';
      case ProgrammingLanguage.kotlin:
        return 'kotlin';
      case ProgrammingLanguage.flutter:
        return 'flutter';
    }
  }
}
