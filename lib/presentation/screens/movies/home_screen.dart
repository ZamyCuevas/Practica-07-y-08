import 'package:cinemapedia_220296_/presentation/providers/providers.dart';
import 'package:cinemapedia_220296_/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home-screen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: _HomeView(),
      bottomNavigationBar: CustomButtonNavigationbar(),
    );
  }
}

class _HomeView extends ConsumerStatefulWidget {
  const _HomeView();

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<_HomeView> {
  bool _dateInitialized = false;

  @override
  void initState() {
    super.initState();

    // Inicializar localización en español de forma asincrónica
    initializeDateFormatting('es_ES', null).then((_) {
      if (mounted) {
        setState(() {
          _dateInitialized = true;
        });
      }
    });

    // Cargar las páginas de películas de forma asincrónica
    Future.microtask(() {
      ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
      ref.read(popularMoviesProvider.notifier).loadNextPage();
      ref.read(topRatedMoviesProvider.notifier).loadNextPage();
      ref.read(upcomingMoviesProvider.notifier).loadNextPage();
      ref.read(mexicanMoviesProvider.notifier).loadNextPage();
    });
  }

  @override
  Widget build(BuildContext context) {
    final initialLoading = ref.watch(initialLoadingProvider);
    if (initialLoading) return const FullscreenLoader();

    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
    final popular = ref.watch(popularMoviesProvider);
    final topRated = ref.watch(topRatedMoviesProvider);
    final upcomingMovies = ref.watch(upcomingMoviesProvider);
    final mexicanMovies = ref.watch(mexicanMoviesProvider);
    final slideShowMovies = ref.watch(movieSlideshowProvider);

    // Fecha dinámica en español
    final today = DateTime.now();
    final formattedDate = _dateInitialized
        ? DateFormat('EEEE d MMMM', 'es_ES').format(today)
        : '';
    final currentMonthName = _dateInitialized
        ? DateFormat('MMMM', 'es_ES').format(today)
        : '';

    // Filtrar películas próximas solo del mes y año actual
    final upcomingThisMonth = upcomingMovies
        .where(
          (movie) =>
              movie.releaseDate.month == today.month &&
              movie.releaseDate.year == today.year,
        )
        .toList();

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          floating: true,
          centerTitle: false,
          flexibleSpace: FlexibleSpaceBar(
            titlePadding: const EdgeInsetsDirectional.only(
              start: 8,
              bottom: 12,
            ),
            title: Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 4),
                child: CustomAppbar(),
              ),
            ),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return Column(
              children: [
                MovieSlidershow(movies: slideShowMovies),

                // En cines
                MovieHorizontalListview(
                  movies: nowPlayingMovies,
                  title: 'En cines',
                  subTitle: formattedDate,
                  showPopularityAndVote: true,
                  showReleaseDate: false,
                  loadNextPage: () => ref
                      .read(nowPlayingMoviesProvider.notifier)
                      .loadNextPage(),
                ),

                MovieHorizontalListview(
                  movies: upcomingThisMonth,
                  title: 'Próximamente',
                  subTitle: currentMonthName,
                  showPopularityAndVote: false,
                  showReleaseDate: true,
                  loadNextPage: () =>
                      ref.read(upcomingMoviesProvider.notifier).loadNextPage(),
                ),

                // Populares
                MovieHorizontalListview(
                  movies: popular,
                  title: 'Populares',
                  showPopularityAndVote: true,
                  showReleaseDate: false,
                  loadNextPage: () =>
                      ref.read(popularMoviesProvider.notifier).loadNextPage(),
                ),

                // Mejor valoradas
                MovieHorizontalListview(
                  movies: topRated,
                  title: 'Mejor valoradas',
                  showPopularityAndVote: true,
                  showReleaseDate: false,
                  loadNextPage: () =>
                      ref.read(topRatedMoviesProvider.notifier).loadNextPage(),
                ),

                // Cine Mexicano
                MovieHorizontalListview(
                  movies: mexicanMovies,
                  title: 'Cine Mexicano',
                  showPopularityAndVote: true,
                  showReleaseDate: false,
                  loadNextPage: () =>
                      ref.read(mexicanMoviesProvider.notifier).loadNextPage(),
                ),

                const SizedBox(height: 10),
              ],
            );
          }, childCount: 1),
        ),
      ],
    );
  }
}
