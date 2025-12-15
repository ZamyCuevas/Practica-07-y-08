import 'package:cinemapedia_220296_/domain/datasources/series_datasource.dart';
import 'package:cinemapedia_220296_/domain/entities/tv_serie.dart';
import 'package:cinemapedia_220296_/domain/repositories/series_repository.dart';

class SeriesRepositoryImpl extends SeriesRepository {
  final SeriesDatasource datasource;

  SeriesRepositoryImpl(this.datasource);

  @override
  Future<List<TvSerie>> getAiringTodaySeries({int page = 1}) {
    return datasource.getAiringTodaySeries(page: page);
  }

  @override
  Future<List<TvSerie>> getOnTheAirSeries({int page = 1}) {
    return datasource.getOnTheAirSeries(page: page);
  }

  @override
  Future<List<TvSerie>> getPopularSeries({int page = 1}) {
    return datasource.getPopularSeries(page: page);
  }

  @override
  Future<List<TvSerie>> getTopRatedSeries({int page = 1}) {
    return datasource.getTopRatedSeries(page: page);
  }

  @override
  Future<List<TvSerie>> getMexicanSeries({int page = 1}) {
    return datasource.getMexicanSeries(page: page);
  }
}