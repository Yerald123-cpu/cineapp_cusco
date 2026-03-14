import '../models/movie.dart';

const _catalogo = [
  {
    'id': 1,
    'title': 'Wiñaypacha',
    'overview': 'Una pareja de ancianos en los Andes espera el regreso de su hijo con fe inquebrantable.',
    'vote_average': 7.8,
    'poster_path': null
  },
  {
    'id': 2,
    'title': 'La Boca del Lobo',
    'overview': 'Un destacamento militar enfrenta dilemas morales en un pueblo andino durante el conflicto interno.',
    'vote_average': 8.2,
    'poster_path': null
  },
  {
    'id': 3,
    'title': 'Retablo',
    'overview': 'Un joven aprende el arte del retablo mientras descubre una verdad que sacude su mundo.',
    'vote_average': 7.5,
    'poster_path': null
  }
];

class MovieService {
  Future<List<Movie>> fetchMovies() async {

    await Future.delayed(const Duration(milliseconds: 800));

    const int mockStatusCode = 200;

    if (mockStatusCode != 200) {
      throw Exception('Error en la red: $mockStatusCode');
    }

    return _catalogo
        .map((m) => Movie.fromJson(Map<String, dynamic>.from(m)))
        .toList();
  }
}