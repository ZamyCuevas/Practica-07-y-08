// lib/presentation/screens/series/series_screen.dart
import 'package:cinemapedia_220296_/domain/entities/tv_serie.dart';
import 'package:cinemapedia_220296_/presentation/providers/providers.dart';
import 'package:cinemapedia_220296_/presentation/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

/// Pantalla de series de televisión
class SeriesScreen extends StatelessWidget {
  static const name = 'series-screen';

  const SeriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: _SeriesView(),
      bottomNavigationBar: CustomButtonNavigationbar(),
    );
  }
}

class _SeriesView extends ConsumerStatefulWidget {
  const _SeriesView();

  @override
  _SeriesViewState createState() => _SeriesViewState();
}

class _SeriesViewState extends ConsumerState<_SeriesView> {
@override
void initState() {
  super.initState();
  initializeDateFormatting('es_ES', null);
  
  // Inicializar las funciones de fetch primero
  ref.read(initializeAiringTodayProvider);
  ref.read(initializeOnTheAirProvider);
  ref.read(initializePopularProvider);
  ref.read(initializeTopRatedProvider);
  ref.read(initializeMexicanProvider);
  
  // Luego cargar las páginas
  ref.read(airingTodaySeriesProvider.notifier).loadNextPage();
  ref.read(onTheAirSeriesProvider.notifier).loadNextPage();
  ref.read(popularSeriesProvider.notifier).loadNextPage();
  ref.read(topRatedSeriesProvider.notifier).loadNextPage();
  ref.read(mexicanSeriesProvider.notifier).loadNextPage();
}

  String get currentFormattedDate {
    final now = DateTime.now();
    final formatter = DateFormat('EEEE, d \'de\' MMMM', 'es_ES');
    return formatter.format(now);
  }

  String get currentMonthName {
    final now = DateTime.now();
    final formatter = DateFormat('MMMM', 'es_ES');
    return formatter.format(now);
  }

  @override
  Widget build(BuildContext context) {
    final airingTodaySeries = ref.watch(airingTodaySeriesProvider);
    final serieSlideshowSeries = ref.watch(serieSlideshowProvider);
    final onTheAirSeries = ref.watch(onTheAirSeriesProvider);
    final popularSeries = ref.watch(popularSeriesProvider);
    final topRatedSeries = ref.watch(topRatedSeriesProvider);
    final mexicanSeries = ref.watch(mexicanSeriesProvider);

    // Filtrar series del mes actual
    final onTheAirCurrentMonth = onTheAirSeries.where((serie) {
      final now = DateTime.now();
      final airDate = serie.firstAirDate;
      return airDate.year == now.year && airDate.month == now.month;
    }).toList();

    // Ordenar series mexicanas por fecha descendente
    final mexicanSeriesSorted = List<TvSerie>.from(mexicanSeries);
    mexicanSeriesSorted.sort((a, b) => b.firstAirDate.compareTo(a.firstAirDate));

    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          floating: true,
          flexibleSpace: FlexibleSpaceBar(
            title: CustomAppbar(),
          ),
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              return Column(
                children: [
                  SerieSlidershow(series: serieSlideshowSeries),
                  
                  SerieHorizontalListview(
                    series: airingTodaySeries,
                    title: 'Al aire hoy',
                    subTitle: currentFormattedDate,
                    loadNextPage: () =>
                        ref.read(airingTodaySeriesProvider.notifier).loadNextPage(),
                  ),

                  SerieHorizontalListview(
                    series: onTheAirCurrentMonth,
                    title: 'Próximamente',
                    subTitle: currentMonthName,
                    loadNextPage: () =>
                        ref.read(onTheAirSeriesProvider.notifier).loadNextPage(),
                    showAirDate: true,
                  ),

                  SerieHorizontalListview(
                    series: popularSeries,
                    title: 'Populares',
                    subTitle: null,
                    loadNextPage: () =>
                        ref.read(popularSeriesProvider.notifier).loadNextPage(),
                  ),

                  SerieHorizontalListview(
                    series: topRatedSeries,
                    title: 'Mejor valoradas',
                    subTitle: '⭐️⭐️⭐️⭐️⭐️',
                    loadNextPage: () =>
                        ref.read(topRatedSeriesProvider.notifier).loadNextPage(),
                  ),

                  SerieHorizontalListview(
                    series: mexicanSeriesSorted,
                    title: 'Series Mexicanas',
                    loadNextPage: () =>
                        ref.read(mexicanSeriesProvider.notifier).loadNextPage(),
                  ),

                  const SizedBox(height: 10),
                ],
              );
            },
            childCount: 1,
          ),
        ),
      ],
    );
  }
}