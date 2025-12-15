import 'package:cinemapedia_220296_/domain/entities/tv_serie.dart';

abstract class SeriesRepository {
  Future<List<TvSerie>> getAiringTodaySeries({int page = 1});
  Future<List<TvSerie>> getOnTheAirSeries({int page = 1});
  Future<List<TvSerie>> getPopularSeries({int page = 1}); // ← AGREGAR
  Future<List<TvSerie>> getTopRatedSeries({int page = 1}); // ← AGREGAR
  Future<List<TvSerie>> getMexicanSeries({int page = 1}); // ← AGREGAR
}