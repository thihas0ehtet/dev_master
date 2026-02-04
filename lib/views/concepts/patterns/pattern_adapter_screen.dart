import 'package:flutter/material.dart';
import '../../../models/movie.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class PatternAdapterScreen extends StatelessWidget {
  const PatternAdapterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter:
          '''// Adapter: convert legacy data into a modern model.
class LegacyMovieData {
  final String name;
  final String type;
  final int release;

  LegacyMovieData(this.name, this.type, this.release);
}

class LegacyMovieAdapter {
  Movie adapt(LegacyMovieData legacy) {
    return Movie(
      id: 'legacy-\${legacy.name}',
      title: legacy.name,
      genre: legacy.type,
      year: legacy.release,
      rating: 4.0,
      director: 'Unknown',
    );
  }
}
''',
      ProgrammingLanguage.swift:
          '''// Adapter: convert legacy data into a modern model.
struct LegacyMovieData {
  let name: String
  let type: String
  let release: Int
}

final class LegacyMovieAdapter {
  func adapt(_ legacy: LegacyMovieData) -> Movie {
    Movie(
      id: "legacy-\\(legacy.name)",
      title: legacy.name,
      genre: legacy.type,
      year: legacy.release,
      rating: 4.0,
      director: "Unknown"
    )
  }
}
''',
      ProgrammingLanguage.kotlin:
          '''// Adapter: convert legacy data into a modern model.
data class LegacyMovieData(
  val name: String,
  val type: String,
  val release: Int
)

class LegacyMovieAdapter {
  fun adapt(legacy: LegacyMovieData): Movie {
    return Movie(
      id = "legacy-\${legacy.name}",
      title = legacy.name,
      genre = legacy.type,
      year = legacy.release,
      rating = 4.0,
      director = "Unknown"
    )
  }
}
''',
    };

    final legacy = LegacyMovieData('Retro Cinema', 'Classic', 1995);
    final modern = LegacyMovieAdapter().adapt(legacy);

    return ConceptScaffold(
      title: 'Adapter',
      description:
          'Adapter translates an incompatible interface into one the app expects. Legacy data becomes a Movie model.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Text(
              'Adapted movie: ${modern.title} • ${modern.genre} • ${modern.year}'),
        ),
      ],
    );
  }
}

class LegacyMovieData {
  final String name;
  final String type;
  final int release;

  LegacyMovieData(this.name, this.type, this.release);
}

class LegacyMovieAdapter {
  Movie adapt(LegacyMovieData legacy) {
    return Movie(
      id: 'legacy-${legacy.name}',
      title: legacy.name,
      genre: legacy.type,
      year: legacy.release,
      rating: 4.0,
      director: 'Unknown',
    );
  }
}
