import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';

final _factoryProvider = StateProvider<String>((ref) => 'sci-fi');

class PatternFactoryScreen extends ConsumerWidget {
  const PatternFactoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final type = ref.watch(_factoryProvider);
    final factory = MovieFactory();
    final movie = factory.create(type);

    return ConceptScaffold(
      title: 'Factory',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Movie: ${movie.title} • ${movie.genre}'),
              const SizedBox(height: 12),
              DropdownButton<String>(
                value: type,
                items: const [
                  DropdownMenuItem(value: 'sci-fi', child: Text('Sci-Fi')),
                  DropdownMenuItem(value: 'drama', child: Text('Drama')),
                ],
                onChanged: (value) =>
                    ref.read(_factoryProvider.notifier).state = value ?? 'sci-fi',
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MovieFactory {
  MovieData create(String type) {
    switch (type) {
      case 'drama':
        return MovieData('The River of Ideas', 'Drama');
      case 'sci-fi':
      default:
        return MovieData('Patterns of Tomorrow', 'Sci-Fi');
    }
  }
}

class MovieData {
  final String title;
  final String genre;
  MovieData(this.title, this.genre);
}
