import '../viewmodels/settings_viewmodel.dart';

class CodeSample {
  final ProgrammingLanguage language;
  final String code;

  const CodeSample({
    required this.language,
    required this.code,
  });
}

class ConceptItem {
  final String title;
  final String route;
  final String category;
  final String subtitle;
  final String conceptImage;
  final String description;
  final String usage;
  final String pros;
  final String cons;
  final List<CodeSample> codeSamples;

  const ConceptItem({
    required this.title,
    required this.route,
    required this.category,
    required this.subtitle,
    required this.conceptImage,
    required this.description,
    required this.usage,
    required this.pros,
    required this.cons,
    required this.codeSamples,
  });
}
