import 'package:cinemapedia_220296_/domain/entities/movie.dart';
import 'package:cinemapedia_220296_/presentation/screens/screens.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  // Ruta inicial: muestra el slash screen animado.
  initialLocation: '/slash',

  routes: [
    // Slash screen animado
    GoRoute(
      path: '/slash',
      name: SlashScreen.name,
      builder: (context, state) => const SlashScreen(),
    ),

    // Pantalla principal (Home)
    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(),
      routes: [
        GoRoute(
          path: 'movie/:id',
          name: MovieScreen.name,
          builder: (context, state) {
            final movieID = state.pathParameters['id'] ?? 'no-id';
            final movie = state.extra as Movie?;
            return MovieScreen(movieID: movieID, movie: movie);
          },
        ),
      ],
    ),

    // Ruta para Series Screen
    GoRoute(
      path: '/series',
      name: SeriesScreen.name,
      builder: (context, state) => const SeriesScreen(),
    ),
  ],
);
