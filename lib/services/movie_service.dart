import '../models/movie.dart';

class MovieService {
  const MovieService();

  List<Movie> fetchFeatured() {
    return const [
      Movie(
        id: 'm1',
        title: 'The River of Ideas',
        genre: 'Drama',
        year: 2021,
        rating: 4.6,
        director: 'Ava Moreno',
      ),
      Movie(
        id: 'm2',
        title: 'Flutter & the City',
        genre: 'Tech Romance',
        year: 2023,
        rating: 4.2,
        director: 'Kai Patel',
      ),
      Movie(
        id: 'm3',
        title: 'Patterns of Tomorrow',
        genre: 'Sci-Fi',
        year: 2024,
        rating: 4.8,
        director: 'Noah Lee',
      ),
      Movie(
        id: 'm4',
        title: 'SOLID Ground',
        genre: 'Thriller',
        year: 2022,
        rating: 4.1,
        director: 'Zoe Kim',
      ),
    ];
  }
}
