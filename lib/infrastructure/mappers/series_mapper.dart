import 'package:cinemapedia_220296_/domain/entities/tv_serie.dart';
import 'package:cinemapedia_220296_/infrastructure/models/tmdb/series_tmdb_response.dart';

/// Mapper que convierte los datos de la API de TMDB a entidades de dominio
/// 
/// Se encarga de transformar SerieDb (modelo de infraestructura) a TvSerie (entidad de dominio)
/// y manejar casos donde los datos puedan ser nulos o inválidos
class SerieMapper {
  
  /// Convierte un objeto SerieDb de la API a una entidad TvSerie
  static TvSerie serieDbToEntity(SerieDb serieDb) => TvSerie(
    id: serieDb.id,
    name: serieDb.name,
    overview: serieDb.overview,
    posterPath: serieDb.posterPath != null
      ? 'https://image.tmdb.org/t/p/w500${serieDb.posterPath}'
      : 'https://via.placeholder.com/500x750/CCCCCC/FFFFFF?text=Sin+Poster',
    backdropPath: serieDb.backdropPath != null
      ? 'https://image.tmdb.org/t/p/w500${serieDb.backdropPath}'
      : 'https://via.placeholder.com/500x280/CCCCCC/FFFFFF?text=Sin+Imagen',
    firstAirDate: serieDb.firstAirDate,
    lastAirDate: null, // Este campo se obtendría de una llamada detallada
    voteAverage: serieDb.voteAverage,
    popularity: serieDb.popularity,
    genreIds: serieDb.genreIds.map((id) => id.toString()).toList(),
    numberOfSeasons: 1, // Default, se obtendría de llamada detallada
    numberOfEpisodes: 1, // Default, se obtendría de llamada detallada
    status: 'Unknown', // Default, se obtendría de llamada detallada
    originCountry: serieDb.originCountry,
  );

  /// Convierte una lista de SerieDb a una lista de TvSerie
  static List<TvSerie> serieDbListToEntityList(List<SerieDb> serieDbList) {
    return serieDbList
        .where((serieDb) => serieDb.posterPath != null && serieDb.posterPath != 'no-poster')
        .map((serieDb) => serieDbToEntity(serieDb))
        .toList();
  }
}