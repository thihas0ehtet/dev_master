import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class OopCompositionScreen extends StatelessWidget {
  const OopCompositionScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final movie = MovieWithDirector('Flutter & the City', Director('Kai Patel'));

    return ConceptScaffold(
      title: 'Composition',
      sections: [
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
