import 'package:flutter/material.dart';
import '../../../models/movie.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class PatternAdapterScreen extends StatelessWidget {
  const PatternAdapterScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final legacy = LegacyMovieData('Retro Cinema', 'Classic', 1995);
    final modern = LegacyMovieAdapter().adapt(legacy);

    return ConceptScaffold(
      title: 'Adapter',
      sections: [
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
