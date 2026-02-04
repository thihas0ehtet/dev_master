class Movie {
  final String id;
  final String title;
  final String genre;
  final int year;
  final double rating;
  final String director;
  final bool isFavorite;

  const Movie({
    required this.id,
    required this.title,
    required this.genre,
    required this.year,
    required this.rating,
    required this.director,
    this.isFavorite = false,
  });

  Movie copyWith({
    String? id,
    String? title,
    String? genre,
    int? year,
    double? rating,
    String? director,
    bool? isFavorite,
  }) {
    return Movie(
      id: id ?? this.id,
      title: title ?? this.title,
      genre: genre ?? this.genre,
      year: year ?? this.year,
      rating: rating ?? this.rating,
      director: director ?? this.director,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
