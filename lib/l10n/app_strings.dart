import '../viewmodels/settings_viewmodel.dart';

class AppStrings {
  final AppLanguage language;

  const AppStrings(this.language);

  bool get _isMyanmar => language == AppLanguage.myanmar;

  String get appTitle =>
      _isMyanmar ? 'DevMaster (Level Up)' : 'DevMaster (Level Up)';
  String get headerTitle => _isMyanmar
      ? 'DevMaster နှင့် Software Concepts (အဆင့်မြင့်)'
      : 'Advanced DevMaster & Software Concepts';
  String get headerSubtitle => _isMyanmar
      ? 'Clean architecture၊ design patterns နှင့် testing ကို လေ့လာပါ။'
      : 'Explore clean architecture, design patterns, and testing with movie-inspired demos.';
  String get drawerBrowse =>
      _isMyanmar ? 'ကဏ္ဍလိုက် လေ့လာရန်' : 'Browse concepts by category';
  String get settings => _isMyanmar ? 'Settings' : 'Settings';
  String get languageLabel => _isMyanmar ? 'ဘာသာစကား' : 'Language';
  String get english => _isMyanmar ? 'English' : 'English';
  String get myanmar => _isMyanmar ? 'Myanmar' : 'Myanmar';
  String get programmingLanguage =>
      _isMyanmar ? 'Programming Language' : 'Programming language';
  String get flutter => _isMyanmar ? 'Flutter' : 'Flutter';
  String get swift => _isMyanmar ? 'Swift' : 'Swift';
  String get kotlin => _isMyanmar ? 'Kotlin' : 'Kotlin';
  String get darkMode => _isMyanmar ? 'အမှောင်မုဒ်' : 'Dark mode';
}
