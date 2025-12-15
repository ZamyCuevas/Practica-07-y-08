import 'package:cinemapedia_220296_/config/constants/environment.dart';
import 'package:cinemapedia_220296_/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia_220296_/domain/entities/movie.dart';
import 'package:cinemapedia_220296_/infrastructure/mappers/movie_mapper.dart';
import 'package:cinemapedia_220296_/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:dio/dio.dart';

class MoviedbDataSource extends MoviesDatasource {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  @override
  /// Realiza petición GET al endpoint de películas en cartelera
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response = await dio.get(
      '/movie/now_playing',
      queryParameters: {'page': page},
    );
    final movieDBResponse = MovieDbResponse.fromJson(response.data);

    /// Filtra películas sin póster y las convierte a entidades
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();
    return movies;
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
    /// Realiza petición GET al endpoint de películas en cartelera
    final response = await dio.get(
      '/movie/popular',
      queryParameters: {'page': page},
    );
    final movieDBResponse = MovieDbResponse.fromJson(response.data);

    /// Filtra películas sin póster y las convierte a entidades
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();

    return movies;
  }

  @override
  Future<List<Movie>> getUpcoming({int page = 1}) async {
    final response = await dio.get(
      '/movie/upcoming',
      queryParameters: {'page': page},
    );

    final movieDBResponse = MovieDbResponse.fromJson(response.data);

    /// Filtra películas sin póster y las convierte a entidades
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();

    return movies;
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    /// Realiza petición GET al endpoint de películas en cartelera
    final response = await dio.get(
      '/movie/top_rated',
      queryParameters: {'page': page},
    );
    final movieDBResponse = MovieDbResponse.fromJson(response.data);

    /// Filtra películas sin póster y las convierte a entidades
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();

    return movies;
  }

  @override
  Future<List<Movie>> getMexicanMovies({int page = 1}) async {
    final response = await dio.get(
      '/discover/movie',
      queryParameters: {
        'page': page,
        'with_original_language': 'es',
        'with_origin_country': 'MX',
        'region': 'MX',
        'sort_by': 'vote_average.desc', // 🔹 Mejor calificadas
        'vote_count.gte': 50, // 🔹 Mínimo 50 votos
      },
    );
    final movieDBResponse = MovieDbResponse.fromJson(response.data);

    /// Filtra películas sin póster y las convierte a entidades
    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();

    return movies;
  }

  @override
  Future<List<Movie>> searchMovies(String query, {int page = 1}) async {
    final response = await dio.get(
      '/search/movie',
      queryParameters: {'page': page, 'query': query},
    );

    final movieDBResponse = MovieDbResponse.fromJson(response.data);

    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();

    return movies;
  }
}
