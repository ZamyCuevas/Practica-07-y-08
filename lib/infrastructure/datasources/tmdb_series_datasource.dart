import 'package:cinemapedia_220296_/config/constants/environment.dart';
import 'package:cinemapedia_220296_/domain/datasources/series_datasource.dart';
import 'package:cinemapedia_220296_/domain/entities/tv_serie.dart';
import 'package:cinemapedia_220296_/infrastructure/mappers/series_mapper.dart';
import 'package:cinemapedia_220296_/infrastructure/models/tmdb/series_tmdb_response.dart'; // ← Agregar esta importación
import 'package:dio/dio.dart';

class TmdbSeriesDatasource extends SeriesDatasource {
  final dio = Dio(BaseOptions(
    baseUrl: 'https://api.themoviedb.org/3',
    queryParameters: {
      'api_key': Environment.theMovieDbKey,
      'language': 'es-MX'
    }
  ));

  List<TvSerie> _jsonToSeries(Map<String, dynamic> json) {
    final seriesResponse = SeriesResponse.fromJson(json);
    final List<TvSerie> series = seriesResponse.results
        .where((serieDb) => serieDb.posterPath != null && serieDb.posterPath != 'no-poster')
        .map((serieDb) => SerieMapper.serieDbToEntity(serieDb))
        .toList();
    return series;
  }

  @override
  Future<List<TvSerie>> getAiringTodaySeries({int page = 1}) async {
    final response = await dio.get('/tv/airing_today', 
      queryParameters: {'page': page});
    return _jsonToSeries(response.data);
  }

  @override
  Future<List<TvSerie>> getOnTheAirSeries({int page = 1}) async {
    final response = await dio.get('/tv/on_the_air',
      queryParameters: {'page': page});
    return _jsonToSeries(response.data);
  }

  @override
  Future<List<TvSerie>> getPopularSeries({int page = 1}) async {
    final response = await dio.get('/tv/popular',
      queryParameters: {'page': page});
    return _jsonToSeries(response.data);
  }

  @override
  Future<List<TvSerie>> getTopRatedSeries({int page = 1}) async {
    final response = await dio.get('/tv/top_rated',
      queryParameters: {'page': page});
    return _jsonToSeries(response.data);
  }

  @override
  Future<List<TvSerie>> getMexicanSeries({int page = 1}) async {
    final response = await dio.get('/discover/tv', queryParameters: {
      'with_origin_country': 'MX',
      'page': page,
    });
    return _jsonToSeries(response.data);
  }
}