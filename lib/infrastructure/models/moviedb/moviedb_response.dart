import 'movie_moviedb.dart';

// Este modelo representa la respuesta completa que manda la API de TheMovieDB
// cuando pedimos la lista de películas en cartelera.
// Aquí no solo vienen las películas, también incluye información extra como
// la página actual, el total de páginas, y el rango de fechas de los estrenos.

class MovieDbResponse {
  MovieDbResponse({
    required this.dates,
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  final Dates? dates; // Rango de fechas de las películas (inicio y fin)
  final int page; // Número de la página actual (para paginación)
  final List<MovieMovieDB> results; // Lista con las películas
  final int totalPages; // Total de páginas disponibles
  final int totalResults; // Total de resultados encontrados

  // Este constructor convierte el JSON que manda la API en una instancia de MovieDbResponse.
  // Si vienen fechas, las convierte con la clase Dates, y si no, las deja en null.
  factory MovieDbResponse.fromJson(Map<String, dynamic> json) => MovieDbResponse(
        dates: json["dates"] != null ? Dates.fromJson(json["dates"]) : null,
        page: json["page"],
        results: List<MovieMovieDB>.from(
            json["results"].map((x) => MovieMovieDB.fromJson(x))),
        totalPages: json["total_pages"],
        totalResults: json["total_results"],
      );

  // Convierte la respuesta completa de nuevo a formato JSON.
  // Esto puede servir si queremos guardar o enviar los datos nuevamente.
  Map<String, dynamic> toJson() => {
        "dates": dates?.toJson(),
        "page": page,
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
        "total_pages": totalPages,
        "total_results": totalResults,
      };
}

// Esta clase maneja el rango de fechas (mínima y máxima) que aparece
// en los resultados de las películas en cartelera.
// Básicamente dice desde qué fecha hasta qué fecha son válidas las películas mostradas.

class Dates {
  Dates({
    required this.maximum,
    required this.minimum,
  });

  final DateTime maximum; // Fecha más reciente del rango
  final DateTime minimum; // Fecha más antigua del rango

  // Crea el objeto Dates a partir del JSON de la API.
  factory Dates.fromJson(Map<String, dynamic> json) => Dates(
        maximum: DateTime.parse(json["maximum"]),
        minimum: DateTime.parse(json["minimum"]),
      );

  // Convierte el objeto Dates a formato JSON.
  // Aquí se asegura de que las fechas queden bien formateadas (YYYY-MM-DD).
  Map<String, dynamic> toJson() => {
        "maximum":
            "${maximum.year.toString().padLeft(4, '0')}-${maximum.month.toString().padLeft(2, '0')}-${maximum.day.toString().padLeft(2, '0')}",
        "minimum":
            "${minimum.year.toString().padLeft(4, '0')}-${minimum.month.toString().padLeft(2, '0')}-${minimum.day.toString().padLeft(2, '0')}",
      };
}
