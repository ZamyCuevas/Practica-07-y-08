class TvSerie {
  final int id;
  final String name;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final DateTime firstAirDate;
  final DateTime? lastAirDate;
  final double voteAverage;
  final double popularity;
  final List<String> genreIds;
  final int numberOfSeasons;
  final int numberOfEpisodes; // ← AGREGAR
  final String status; // ← AGREGAR
  final List<String> originCountry; // ← AGREGAR

  TvSerie({
    required this.id,
    required this.name,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.firstAirDate,
    this.lastAirDate,
    required this.voteAverage,
    required this.popularity,
    required this.genreIds,
    required this.numberOfSeasons,
    required this.numberOfEpisodes, // ← AGREGAR
    required this.status, // ← AGREGAR
    required this.originCountry, // ← AGREGAR
  });
}