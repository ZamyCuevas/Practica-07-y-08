import 'package:cinemapedia_220296_/config/constants/environment.dart';
import 'package:cinemapedia_220296_/domain/entities/movie.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class MovieScreen extends StatelessWidget {
  static const name = 'movie-screen';
  final String movieID;
  final Movie? movie;

  const MovieScreen({super.key, required this.movieID, this.movie});

  List<String> _genreNamesFromIds(List<int> ids) {
    // Mapeo simple de ids a nombres (común en TMDB)
    const mapping = {
      28: 'Acción',
      12: 'Aventura',
      16: 'Animación',
      35: 'Comedia',
      18: 'Drama',
      27: 'Terror',
      53: 'Suspense',
      10752: 'Bélica',
      878: 'Ciencia ficción',
      9648: 'Misterio',
    };

    return ids.map((id) => mapping[id] ?? 'Género').take(3).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final title = movie?.title ?? 'Película #$movieID';
    final overview = movie?.overview ?? 'Sin descripción disponible.';
    final poster = movie?.posterPath ?? '';
    final backdrop = movie?.backdropPath ?? poster;
    final genres = movie != null
        ? _genreNamesFromIds(movie!.genreIds)
        : <String>[];

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 320,
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            automaticallyImplyLeading: true,
            title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
            actions: [
              IconButton(
                icon: const Icon(Icons.favorite_border),
                onPressed: () {},
                tooltip: 'Favorito',
              ),
              IconButton(
                icon: const Icon(Icons.share_outlined),
                onPressed: () {},
                tooltip: 'Compartir',
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  if (backdrop.isNotEmpty)
                    Image.network(backdrop, fit: BoxFit.cover),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.2),
                            Colors.black.withOpacity(0.6),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Poster sobre fondo con blur simulado
                  if (poster.isNotEmpty)
                    Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            poster,
                            width: 120,
                            height: 180,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Tarjeta de detalles clave bajo el AppBar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ...genres.map((g) => Chip(label: Text(g))).toList(),
                          Chip(
                            avatar: const Icon(Icons.star, color: Colors.amber),
                            label: Text(
                              movie?.voteAverage != null
                                  ? movie!.voteAverage.toStringAsFixed(1)
                                  : '-',
                            ),
                          ),
                          if (movie?.releaseDate != null)
                            Chip(
                              avatar: const Icon(Icons.calendar_today),
                              label: Text(
                                '${movie!.releaseDate!.day}/${movie!.releaseDate!.month}/${movie!.releaseDate!.year}',
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Sinopsis en tarjeta separada
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Sinopsis', style: theme.textTheme.titleMedium),
                      const SizedBox(height: 8),
                      Text(overview, style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Carrusel horizontal de actores con tarjetas más visuales
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 0, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Reparto', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 230,
                    child: FutureBuilder<List<Map<String, String>>>(
                      future: _fetchCast(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (!snapshot.hasData || snapshot.data!.isEmpty) {
                          return const Center(
                            child: Text('No hay información del reparto'),
                          );
                        }

                        final cast = snapshot.data!;
                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.only(right: 16),
                          itemCount: cast.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, index) {
                            final actor = cast[index];
                            final hasPhoto =
                                actor['profile'] != null &&
                                actor['profile']!.isNotEmpty;
                            return SizedBox(
                              width: 150,
                              child: Card(
                                elevation: 3,
                                clipBehavior: Clip.antiAlias,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      height: 150,
                                      width: double.infinity,
                                      child: hasPhoto
                                          ? Image.network(
                                              actor['profile']!,
                                              fit: BoxFit.cover,
                                            )
                                          : Container(
                                              color: Colors.grey.shade300,
                                              child: const Center(
                                                child: Icon(
                                                  Icons.person,
                                                  size: 48,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            actor['name'] ?? '',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            actor['character'] ?? '',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: theme.textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<List<Map<String, String>>> _fetchCast() async {
    try {
      if (movie == null) return [];
      final dio = Dio(
        BaseOptions(
          baseUrl: 'https://api.themoviedb.org/3',
          queryParameters: {
            'api_key': Environment.theMovieDbKey,
            'language': 'es-MX',
          },
        ),
      );

      final response = await dio.get('/movie/${movie!.id}/credits');
      final data = response.data;
      final List cast = data['cast'] ?? [];

      final List<Map<String, String>> parsed = cast.map<Map<String, String>>((
        c,
      ) {
        final profilePath = c['profile_path'];
        final profile = profilePath != null
            ? 'https://image.tmdb.org/t/p/w500$profilePath'
            : '';
        return {
          'name': c['name'] ?? '',
          'character': c['character'] ?? '',
          'profile': profile,
        };
      }).toList();

      return parsed;
    } catch (e) {
      return [];
    }
  }
}

class _PosterHeaderDelegate extends SliverPersistentHeaderDelegate {
  final String poster;
  final String title;
  final List<String> genres;
  final double? voteAverage;
  final DateTime? releaseDate;
  final double maxExtentValue;
  final double minExtentValue;

  _PosterHeaderDelegate({
    required this.poster,
    required this.title,
    required this.genres,
    this.voteAverage,
    this.releaseDate,
    this.maxExtentValue = 220,
    this.minExtentValue = 100,
  });

  @override
  double get maxExtent => maxExtentValue;

  @override
  double get minExtent => minExtentValue;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      true;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final theme = Theme.of(context);
    final double t = (1 - (shrinkOffset / (maxExtent - minExtent))).clamp(
      0.0,
      1.0,
    );

    final posterHeight = 120 + (60 * t); // from 180 -> 120 roughly
    final posterWidth = posterHeight * 0.66;

    return Container(
      color: theme.scaffoldBackgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (poster.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  poster,
                  width: posterWidth,
                  height: posterHeight,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(width: 12),
            Expanded(
              child: Opacity(
                opacity: 0.9,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: genres
                          .map((g) => Chip(label: Text(g)))
                          .toList(),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber.shade700,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          voteAverage != null
                              ? voteAverage!.toStringAsFixed(1)
                              : '-',
                          style: theme.textTheme.bodyLarge,
                        ),
                        const SizedBox(width: 12),
                        if (releaseDate != null)
                          Text(
                            '${releaseDate!.day}/${releaseDate!.month}/${releaseDate!.year}',
                            style: theme.textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
