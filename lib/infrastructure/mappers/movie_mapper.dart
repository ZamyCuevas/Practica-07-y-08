import 'package:cinemapedia_220296_/infrastructure/models/moviedb/movie_moviedb.dart';
import 'package:cinemapedia_220296_/domain/entities/movie.dart';

// Esta clase se encarga de “traducir” los datos que vienen de la API de TheMovieDB
// al formato que usa nuestra app internamente (la entidad Movie).
// En pocas palabras, convierte un modelo externo a algo que nuestra aplicación entienda.
// También se asegura de ajustar las imágenes o valores que faltan para evitar errores.

class MovieMapper {
  // Esta función toma un objeto MovieMovieDB (que viene directo de la API)
  // y lo transforma en un objeto Movie (el que usa nuestro dominio).
  // Aquí se hacen algunas conversiones, como armar las URLs completas de las imágenes
  // y poner imágenes por defecto cuando no existen.

  static Movie movieDBToEntity(MovieMovieDB moviedb) => Movie(
    adult: moviedb.adult, // Indica si es para adultos
    backdropPath: (moviedb.backdropPath != '')
        ? 'http://image.tmdb.org/t/p/w500${moviedb.backdropPath}' // URL completa de la imagen de fondo
        : 'https://sd.keepcalms.com/i-w600/keep-calm-poster-not-found.jpg', // Imagen por defecto si no hay
    genreIds: moviedb.genreIds, // Lista de géneros
    id: moviedb.id, // ID de la película
    originalLanguage: moviedb.originalLanguage, // Idioma original
    originalTitle: moviedb.originalTitle, // Título original
    overview: moviedb.overview, // Descripción de la película
    popularity: moviedb.popularity, // Nivel de popularidad
    posterPath: (moviedb.posterPath != '')
        ? 'http://image.tmdb.org/t/p/w500${moviedb.posterPath}' // URL completa del póster
        : 'no-poster', // Si no hay póster, se marca así
    releaseDate: moviedb.releaseDate, // Fecha de estreno
    title: moviedb.title, // Título visible
    video: moviedb.video, // Indica si tiene video o tráiler
    voteAverage: moviedb.voteAverage, // Promedio de calificación
    voteCount: moviedb.voteCount, // Total de votos recibidos
  );
}
