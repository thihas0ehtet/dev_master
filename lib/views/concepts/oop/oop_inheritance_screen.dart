import 'package:flutter/material.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

class OopInheritanceScreen extends StatelessWidget {
  const OopInheritanceScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final baseMovie = Movie('Patterns of Tomorrow', 2024);
    final animated = AnimatedMovie('Flutter & the City', 2023, 'PixelWorks');

    return ConceptScaffold(
      title: 'Inheritance',
      sections: [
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
