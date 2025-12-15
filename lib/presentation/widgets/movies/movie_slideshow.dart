import 'package:card_swiper/card_swiper.dart';
import 'package:cinemapedia_220296_/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Widget que muestra un carrusel de imágenes de películas.
class MovieSlidershow extends StatelessWidget {
  final List<Movie> movies;

  const MovieSlidershow({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      height: 280,
      width: double.infinity,
      child: Swiper(
        viewportFraction: 0.8,
        scale: 0.9,
        autoplay: true,
        pagination: SwiperPagination(
          margin: const EdgeInsets.only(top: 0),
          builder: DotSwiperPaginationBuilder(
            activeColor: colors.primary,
            color: colors.secondary,
          ),
        ),
        itemCount: movies.length,
        itemBuilder: (context, index) => _Slide(movie: movies[index]),
      ),
    );
  }
}

// Widget interno que representa cada slide individual del carrusel.
class _Slide extends StatelessWidget {
  final Movie movie;

  const _Slide({required this.movie});

  // Determina el color de la clasificación según el rating
  Color _getRatingColor(String rating) {
    switch (rating.toUpperCase()) {
      case 'G':
        return const Color.fromARGB(255, 84, 88, 95);
      case 'PG':
        return Colors.blue;
      case 'PG-13':
        return const Color.fromARGB(255, 33, 44, 166);
      case 'R':
        return const Color.fromARGB(255, 125, 165, 129);
      case 'NC-17':
        return const Color.fromARGB(255, 22, 117, 168);
      default:
        return Colors.grey;
    }
  }

  // Obtiene la clasificación basada en el vote_average
  String _getMovieRating(double voteAverage) {
    if (voteAverage >= 8.0) return 'G';
    if (voteAverage >= 7.0) return 'PG';
    if (voteAverage >= 6.0) return 'PG-13';
    if (voteAverage >= 4.0) return 'R';
    return 'NC-17';
  }

  // 🔹 Función auxiliar para formatear la fecha de forma segura
  String _getFormattedDate(dynamic releaseDate) {
    try {
      if (releaseDate == null) return 'Fecha no disponible';

      // Si viene como String, convertir a DateTime
      if (releaseDate is String) {
        releaseDate = DateTime.parse(releaseDate);
      }

      // Formatear en español con mayúscula inicial
      final formatted = DateFormat('d MMMM yyyy', 'es').format(releaseDate);
      return formatted[0].toUpperCase() + formatted.substring(1);
    } catch (e) {
      return 'Fecha no disponible';
    }
  }

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Colors.black45,
          blurRadius: 19,
          offset: Offset(0, 10),
        ),
      ],
    );

    final rating = _getMovieRating(movie.voteAverage);
    final ratingColor = _getRatingColor(rating);

    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: DecoratedBox(
        decoration: decoration,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Imagen de fondo
              Image.network(
                movie.backdropPath,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress != null) {
                    return const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  }
                  return child;
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(Icons.error_outline),
                  );
                },
              ),

              // Gradiente para legibilidad del texto
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.3),
                      Colors.black.withOpacity(0.8),
                    ],
                    stops: const [0.0, 0.6, 1.0],
                  ),
                ),
              ),

              // Contenido de información
              Positioned(
                left: 20,
                right: 20,
                bottom: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Clasificación visual (píldora)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: ratingColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: ratingColor.withOpacity(0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          rating,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Título
                    Text(
                      movie.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            color: Colors.black,
                            blurRadius: 10,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 8),

                    // Fecha de estreno (ahora segura y formateada)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        _getFormattedDate(movie.releaseDate),
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          shadows: const [
                            Shadow(
                              color: Colors.black,
                              blurRadius: 5,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
