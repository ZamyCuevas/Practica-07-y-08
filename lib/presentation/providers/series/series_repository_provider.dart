import 'package:cinemapedia_220296_/infrastructure/datasources/tmdb_series_datasource.dart';
import 'package:cinemapedia_220296_/infrastructure/repositories/series_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provider que expone el repositorio de series para toda la aplicación
/// 
/// Centraliza la configuración del datasource y repository para inyección de dependencias
final seriesRepositoryProvider = Provider((ref) {
  return SeriesRepositoryImpl(TmdbSeriesDatasource());
});