import 'package:cinemapedia_220296_/domain/entities/tv_serie.dart';
import 'package:cinemapedia_220296_/presentation/providers/series/series_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

typedef SeriesCallback = Future<List<TvSerie>> Function({int page});

// Notifier moderno para flutter_riverpod 3.x
class SeriesNotifier extends Notifier<List<TvSerie>> {
  int currentPage = 0;
  bool isLoading = false;
  late SeriesCallback fetchMoreSeries;

  @override
  List<TvSerie> build() {
    return [];
  }

  Future<void> loadNextPage() async {
    if (isLoading) return;
    isLoading = true;

    currentPage++;
    final List<TvSerie> series = await fetchMoreSeries(page: currentPage);
    state = [...state, ...series];

    await Future.delayed(const Duration(milliseconds: 300));
    isLoading = false;
  }

  void setFetchFunction(SeriesCallback callback) {
    fetchMoreSeries = callback;
  }
}

// Providers individuales usando NotifierProvider
final airingTodaySeriesProvider = NotifierProvider<SeriesNotifier, List<TvSerie>>(() {
  final notifier = SeriesNotifier();
  return notifier;
});

final onTheAirSeriesProvider = NotifierProvider<SeriesNotifier, List<TvSerie>>(() {
  final notifier = SeriesNotifier();
  return notifier;
});

final popularSeriesProvider = NotifierProvider<SeriesNotifier, List<TvSerie>>(() {
  final notifier = SeriesNotifier();
  return notifier;
});

final topRatedSeriesProvider = NotifierProvider<SeriesNotifier, List<TvSerie>>(() {
  final notifier = SeriesNotifier();
  return notifier;
});

final mexicanSeriesProvider = NotifierProvider<SeriesNotifier, List<TvSerie>>(() {
  final notifier = SeriesNotifier();
  return notifier;
});

// Provider para el slideshow de series
final serieSlideshowProvider = Provider<List<TvSerie>>((ref) {
  final airingTodaySeries = ref.watch(airingTodaySeriesProvider);
  if (airingTodaySeries.isEmpty) return [];
  return airingTodaySeries.sublist(0, airingTodaySeries.length > 6 ? 6 : airingTodaySeries.length);
});

// Providers de inicialización
final initializeAiringTodayProvider = Provider<void>((ref) {
  final repository = ref.watch(seriesRepositoryProvider);
  final notifier = ref.read(airingTodaySeriesProvider.notifier);
  notifier.setFetchFunction(repository.getAiringTodaySeries);
});

final initializeOnTheAirProvider = Provider<void>((ref) {
  final repository = ref.watch(seriesRepositoryProvider);
  final notifier = ref.read(onTheAirSeriesProvider.notifier);
  notifier.setFetchFunction(repository.getOnTheAirSeries);
});

final initializePopularProvider = Provider<void>((ref) {
  final repository = ref.watch(seriesRepositoryProvider);
  final notifier = ref.read(popularSeriesProvider.notifier);
  notifier.setFetchFunction(repository.getPopularSeries);
});

final initializeTopRatedProvider = Provider<void>((ref) {
  final repository = ref.watch(seriesRepositoryProvider);
  final notifier = ref.read(topRatedSeriesProvider.notifier);
  notifier.setFetchFunction(repository.getTopRatedSeries);
});

final initializeMexicanProvider = Provider<void>((ref) {
  final repository = ref.watch(seriesRepositoryProvider);
  final notifier = ref.read(mexicanSeriesProvider.notifier);
  notifier.setFetchFunction(repository.getMexicanSeries);
});