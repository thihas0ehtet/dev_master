import 'package:flutter/material.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';

class PatternBuilderScreen extends StatelessWidget {
  const PatternBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Builder: assemble complex objects step-by-step.
class MovieBuilder {
  String title = '';
  String genre = '';
  int year = 2000;

  MovieBuilder setTitle(String value) {
    title = value;
    return this;
  }

  MovieBuilder setGenre(String value) {
    genre = value;
    return this;
  }

  MovieBuilder setYear(int value) {
    year = value;
    return this;
  }

  MovieDraft build() => MovieDraft(title, genre, year);
}

class MovieDraft {
  final String title;
  final String genre;
  final int year;

  MovieDraft(this.title, this.genre, this.year);
}
''',
      ProgrammingLanguage.swift: '''// Builder: assemble complex objects step-by-step.
final class MovieBuilder {
  var title = ""
  var genre = ""
  var year = 2000

  @discardableResult
  func setTitle(_ value: String) -> MovieBuilder {
    title = value
    return self
  }

  @discardableResult
  func setGenre(_ value: String) -> MovieBuilder {
    genre = value
    return self
  }

  @discardableResult
  func setYear(_ value: Int) -> MovieBuilder {
    year = value
    return self
  }

  func build() -> MovieDraft {
    MovieDraft(title: title, genre: genre, year: year)
  }
}

struct MovieDraft {
  let title: String
  let genre: String
  let year: Int
}
''',
      ProgrammingLanguage.kotlin: '''// Builder: assemble complex objects step-by-step.
class MovieBuilder {
  var title = ""
  var genre = ""
  var year = 2000

  fun setTitle(value: String) = apply { title = value }
  fun setGenre(value: String) = apply { genre = value }
  fun setYear(value: Int) = apply { year = value }

  fun build() = MovieDraft(title, genre, year)
}

data class MovieDraft(val title: String, val genre: String, val year: Int)
''',
    };

    final draft = MovieBuilder()
        .setTitle('The River of Ideas')
        .setGenre('Drama')
        .setYear(2021)
        .build();

    return ConceptScaffold(
      title: 'Builder',
      description:
          'Builder separates construction from representation. It makes complex object creation readable and flexible.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
        SectionCard(
          title: 'Demo',
          child: Text('Draft: ${draft.title} • ${draft.genre} • ${draft.year}'),
        ),
      ],
    );
  }
}

class MovieBuilder {
  String title = '';
  String genre = '';
  int year = 2000;

  MovieBuilder setTitle(String value) {
    title = value;
    return this;
  }

  MovieBuilder setGenre(String value) {
    genre = value;
    return this;
  }

  MovieBuilder setYear(int value) {
    year = value;
    return this;
  }

  MovieDraft build() => MovieDraft(title, genre, year);
}

class MovieDraft {
  final String title;
  final String genre;
  final int year;

  MovieDraft(this.title, this.genre, this.year);
}
