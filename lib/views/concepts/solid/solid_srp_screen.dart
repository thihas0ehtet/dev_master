import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class SolidSrpScreen extends StatelessWidget {
  const SolidSrpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter:
          '''// Single Responsibility: one reason to change.
class MovieFormatter {
  String format(String title, double rating) => '\$title • \${rating.toStringAsFixed(1)}';
}

class MoviePrinter {
  void printLine(String text) {
    // Send to UI/logging system.
  }
}
''',
      ProgrammingLanguage.swift:
          '''// Single Responsibility: one reason to change.
final class MovieFormatter {
  func format(_ title: String, _ rating: Double) -> String {
    "(\$title) • (String(format: "%.1f", rating))"
  }
}

final class MoviePrinter {
  func printLine(_ text: String) {
    // Send to UI/logging system.
  }
}
''',
      ProgrammingLanguage.kotlin:
          '''// Single Responsibility: one reason to change.
class MovieFormatter {
  fun format(title: String, rating: Double) =
    "\$title • \${"%.1f".format(rating)}"
}

class MoviePrinter {
  fun printLine(text: String) {
    // Send to UI/logging system.
  }
}
''',
    };

    final formatter = MovieFormatter();
    final formatted = formatter.format('Patterns of Tomorrow', 4.8);

    return ConceptScaffold(
      title: 'Single Responsibility',
      description:
          'Each class has a single responsibility. Formatting is separate from printing so changes stay isolated.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Text('Formatted movie: $formatted'),
        ),
      ],
    );
  }
}

class MovieFormatter {
  String format(String title, double rating) =>
      '$title • ${rating.toStringAsFixed(1)}';
}

class MoviePrinter {
  void printLine(String text) {}
}
