import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class PatternBuilderScreen extends StatelessWidget {
  const PatternBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final draft = MovieBuilder()
        .setTitle('The River of Ideas')
        .setGenre('Drama')
        .setYear(2021)
        .build();

    return ConceptScaffold(
      title: 'Builder',
      sections: [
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
