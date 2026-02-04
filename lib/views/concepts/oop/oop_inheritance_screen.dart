import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class OopInheritanceScreen extends StatelessWidget {
  const OopInheritanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter:
          '''// Inheritance: AnimatedMovie extends Movie.
class Movie {
  final String title;
  final int year;

  Movie(this.title, this.year);

  String summary() => '\$title (\$year)';
}

class AnimatedMovie extends Movie {
  final String studio;

  AnimatedMovie(super.title, super.year, this.studio);

  @override
  String summary() => '\${super.summary()} • Studio: \$studio';
}
''',
      ProgrammingLanguage.swift: '''// Inheritance: AnimatedMovie extends Movie.
class Movie {
  let title: String
  let year: Int

  init(_ title: String, _ year: Int) {
    self.title = title
    self.year = year
  }

  func summary() -> String {
    "(\$title) (\$year))"
  }
}

final class AnimatedMovie: Movie {
  let studio: String

  init(_ title: String, _ year: Int, _ studio: String) {
    self.studio = studio
    super.init(title, year)
  }

  override func summary() -> String {
    "(super.summary()) • Studio: (\$studio)"
  }
}
''',
      ProgrammingLanguage.kotlin:
          '''// Inheritance: AnimatedMovie extends Movie.
open class Movie(val title: String, val year: Int) {
  open fun summary(): String = "\$title (\$year)"
}

class AnimatedMovie(
  title: String,
  year: Int,
  val studio: String
) : Movie(title, year) {
  override fun summary(): String = "\${super.summary()} • Studio: \$studio"
}
''',
    };

    final baseMovie = Movie('Patterns of Tomorrow', 2024);
    final animated = AnimatedMovie('Flutter & the City', 2023, 'PixelWorks');

    return ConceptScaffold(
      title: 'Inheritance',
      description:
          'Inheritance lets a child class reuse and extend behavior from a parent class. AnimatedMovie builds on Movie and adds studio-specific context.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Movie: ${baseMovie.summary()}'),
              const SizedBox(height: 8),
              Text('Animated: ${animated.summary()}'),
            ],
          ),
        ),
      ],
    );
  }
}

class Movie {
  final String title;
  final int year;

  Movie(this.title, this.year);

  String summary() => '$title ($year)';
}

class AnimatedMovie extends Movie {
  final String studio;

  AnimatedMovie(super.title, super.year, this.studio);

  @override
  String summary() => '${super.summary()} • Studio: $studio';
}
