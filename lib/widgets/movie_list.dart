import 'package:flutter/material.dart';
import '../models/movie.dart';

class MovieList extends StatelessWidget {
  final List<Movie> movies;
  final void Function(Movie movie)? onFavorite;
  final void Function(Movie movie, double rating)? onRate;

  const MovieList({
    super.key,
    required this.movies,
    this.onFavorite,
    this.onRate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final movie in movies)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              child: ListTile(
                title: Text(movie.title),
                subtitle: Text('${movie.genre} • ${movie.year} • ${movie.director}'),
                trailing: Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(movie.rating.toStringAsFixed(1)),
                    if (onRate != null)
                      IconButton(
                        onPressed: () {
                          final newRating = (movie.rating + 0.2).clamp(0.0, 5.0);
                          onRate?.call(movie, newRating);
                        },
                        icon: const Icon(Icons.star_rounded, color: Color(0xFFF59E0B)),
                      ),
                    IconButton(
                      onPressed: onFavorite == null ? null : () => onFavorite!(movie),
                      icon: Icon(
                        movie.isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: movie.isFavorite ? const Color(0xFFEF4444) : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
