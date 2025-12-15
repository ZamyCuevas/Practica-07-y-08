/// Modelo que representa la respuesta de la API de TMDB para series de TV
/// 
/// Mapea directamente con la estructura JSON que devuelve la API
class SeriesResponse {
  final int page;
  final List<SerieDb> results;
  final int totalPages;
  final int totalResults;

  SeriesResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory SeriesResponse.fromJson(Map<String, dynamic> json) => SeriesResponse(
    page: json["page"],
    results: List<SerieDb>.from(json["results"].map((x) => SerieDb.fromJson(x))),
    totalPages: json["total_pages"],
    totalResults: json["total_results"],
  );
}

/// Modelo que representa una serie individual en la respuesta de TMDB
class SerieDb {
  final bool adult;
  final String? backdropPath;
  final List<int> genreIds;
  final int id;
  final List<String> originCountry;
  final String originalLanguage;
  final String originalName;
  final String overview;
  final double popularity;
  final String? posterPath;
  final DateTime firstAirDate;
  final String name;
  final double voteAverage;
  final int voteCount;

  SerieDb({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originCountry,
    required this.originalLanguage,
    required this.originalName,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.firstAirDate,
    required this.name,
    required this.voteAverage,
    required this.voteCount,
  });

  factory SerieDb.fromJson(Map<String, dynamic> json) => SerieDb(
    adult: json["adult"] ?? false,
    backdropPath: json["backdrop_path"],
    genreIds: List<int>.from(json["genre_ids"]?.map((x) => x) ?? []),
    id: json["id"],
    originCountry: List<String>.from(json["origin_country"]?.map((x) => x) ?? []),
    originalLanguage: json["original_language"] ?? '',
    originalName: json["original_name"] ?? '',
    overview: json["overview"] ?? '',
    popularity: (json["popularity"] ?? 0).toDouble(),
    posterPath: json["poster_path"],
    firstAirDate: json["first_air_date"] != null 
      ? DateTime.parse(json["first_air_date"])
      : DateTime.now(),
    name: json["name"] ?? 'Sin título',
    voteAverage: (json["vote_average"] ?? 0).toDouble(),
    voteCount: json["vote_count"] ?? 0,
  );
}