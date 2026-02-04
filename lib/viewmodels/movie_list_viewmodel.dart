import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';

final movieServiceProvider = Provider<MovieService>((ref) => const MovieService());

final movieListViewModelProvider =
    StateNotifierProvider<MovieListViewModel, List<Movie>>((ref) {
  final service = ref.read(movieServiceProvider);
  return MovieListViewModel(service.fetchFeatured());
});

class MovieListViewModel extends StateNotifier<List<Movie>> {
  MovieListViewModel(super.state);

  void toggleFavorite(String id) {
    state = [
      for (final movie in state)
        if (movie.id == id)
          movie.copyWith(isFavorite: !movie.isFavorite)
        else
          movie,
    ];
  }

  void updateRating(String id, double rating) {
    state = [
      for (final movie in state)
        if (movie.id == id)
          movie.copyWith(rating: rating)
        else
          movie,
    ];
  }
}
