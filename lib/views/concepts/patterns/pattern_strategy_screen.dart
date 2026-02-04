import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/movie.dart';
import '../../../widgets/code_snippet_card.dart';
import '../../../widgets/movie_list.dart';
import '../../../widgets/section_card.dart';
import '../../../viewmodels/settings_viewmodel.dart';
import '../../concept_scaffold.dart';
import '../../../services/movie_service.dart';

final _strategyProvider = StateProvider<String>((ref) => 'rating');

class PatternStrategyScreen extends ConsumerWidget {
  const PatternStrategyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const codeByLanguage = {
      ProgrammingLanguage.flutter: '''// Strategy: swap algorithms at runtime.
typedef SortStrategy = List<Movie> Function(List<Movie> movies);

List<Movie> byRating(List<Movie> movies) =>
    [...movies]..sort((a, b) => b.rating.compareTo(a.rating));

List<Movie> byYear(List<Movie> movies) =>
    [...movies]..sort((a, b) => b.year.compareTo(a.year));
''',
      ProgrammingLanguage.swift: '''// Strategy: swap algorithms at runtime.
typealias SortStrategy = ([Movie]) -> [Movie]

func byRating(_ movies: [Movie]) -> [Movie] {
  movies.sorted { \$0.rating > \$1.rating }
}

func byYear(_ movies: [Movie]) -> [Movie] {
  movies.sorted { \$0.year > \$1.year }
}
''',
      ProgrammingLanguage.kotlin: '''// Strategy: swap algorithms at runtime.
typealias SortStrategy = (List<Movie>) -> List<Movie>

fun byRating(movies: List<Movie>): List<Movie> =
  movies.sortedByDescending { it.rating }

fun byYear(movies: List<Movie>): List<Movie> =
  movies.sortedByDescending { it.year }
''',
    };

    final strategyKey = ref.watch(_strategyProvider);
    final movies = const MovieService().fetchFeatured();
    final sorted = strategyKey == 'year' ? byYear(movies) : byRating(movies);

    return ConceptScaffold(
      title: 'Strategy',
      description:
          'Strategy lets you swap algorithms without changing the client. Pick a sorting strategy for movie recommendations.',
      sections: [
        const CodeSnippetCard(codeByLanguage: codeByLanguage),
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
