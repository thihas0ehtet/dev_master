import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/movie.dart';
import '../../../widgets/movie_list.dart';
import '../../../widgets/section_card.dart';
import '../../concept_scaffold.dart';
import '../../../services/movie_service.dart';

final _strategyProvider = StateProvider<String>((ref) => 'rating');

class PatternStrategyScreen extends ConsumerWidget {
  const PatternStrategyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final strategyKey = ref.watch(_strategyProvider);
    final movies = const MovieService().fetchFeatured();
    final sorted = strategyKey == 'year' ? byYear(movies) : byRating(movies);

    return ConceptScaffold(
      title: 'Strategy',
      sections: [
        SectionCard(
          title: 'Demo',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 12,
                children: [
                  ChoiceChip(
                    label: const Text('By rating'),
                    selected: strategyKey == 'rating',
                    onSelected: (_) =>
                        ref.read(_strategyProvider.notifier).state = 'rating',
                  ),
                  ChoiceChip(
                    label: const Text('By year'),
                    selected: strategyKey == 'year',
                    onSelected: (_) =>
                        ref.read(_strategyProvider.notifier).state = 'year',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              MovieList(movies: sorted),
            ],
          ),
        ),
      ],
    );
  }
}

typedef SortStrategy = List<Movie> Function(List<Movie> movies);

List<Movie> byRating(List<Movie> movies) =>
    [...movies]..sort((a, b) => b.rating.compareTo(a.rating));

List<Movie> byYear(List<Movie> movies) =>
    [...movies]..sort((a, b) => b.year.compareTo(a.year));
