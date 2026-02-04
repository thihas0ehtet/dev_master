import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class OopCompositionScreen extends StatelessWidget {
  const OopCompositionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Composition: a movie is built from smaller parts.
class Director {
  final String name;
  Director(this.name);
}

class MovieWithDirector {
  final String title;
  final Director director;

  MovieWithDirector(this.title, this.director);
}
''',
      ProgrammingLanguage.swift: '''// Composition: a movie is built from smaller parts.
struct Director {
  let name: String
}

struct MovieWithDirector {
  let title: String
  let director: Director
}
''',
      ProgrammingLanguage.kotlin: '''// Composition: a movie is built from smaller parts.
data class Director(val name: String)

data class MovieWithDirector(
  val title: String,
  val director: Director
)
''',
    };

    final movie = MovieWithDirector('Flutter & the City', Director('Kai Patel'));

    return ConceptScaffold(
      title: 'Composition',
      description:
          'Composition builds complex objects from smaller ones. A movie can include a Director object instead of duplicating director data.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Text('Movie: ${movie.title} • Director: ${movie.director.name}'),
        ),
      ],
    );
  }
}

class Director {
  final String name;
  Director(this.name);
}

class MovieWithDirector {
  final String title;
  final Director director;

  MovieWithDirector(this.title, this.director);
}
