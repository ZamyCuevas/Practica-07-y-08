import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia_220296_/config/helpers/human_formats.dart';
import 'package:cinemapedia_220296_/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MovieHorizontalListview extends StatefulWidget {
  final List<Movie> movies;
  final String? title;
  final String? subTitle;
  final VoidCallback? loadNextPage;
  final bool showPopularityAndVote;
  final bool showReleaseDate;

  const MovieHorizontalListview({
    super.key,
    required this.movies,
    this.title,
    this.subTitle,
    this.loadNextPage,
    required this.showPopularityAndVote,
    required this.showReleaseDate,
  });

  @override
  State<MovieHorizontalListview> createState() =>
      _MovieHorizontalListviewState();
}

class _MovieHorizontalListviewState extends State<MovieHorizontalListview> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (widget.loadNextPage == null) return;

      //  Detectar si ya casi llegamos al final
      if (scrollController.position.pixels + 200 >=
          scrollController.position.maxScrollExtent) {
        print('Cargando las películas siguientes......');
        widget.loadNextPage!();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 370,
      child: Column(
        children: [
          if (widget.title != null || widget.subTitle != null)
            _CurrDate(place: widget.title, formateDate: widget.subTitle),

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: widget.movies.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return _Slide(
                  movie: widget.movies[index],
                  showPopularityAndVote: widget.showPopularityAndVote,
                  showReleaseDate: widget.showReleaseDate,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Movie movie;
  final bool showPopularityAndVote;
  final bool showReleaseDate;
  const _Slide({
    required this.movie,
    required this.showPopularityAndVote,
    required this.showReleaseDate,
  });

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            height: 200,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                movie.posterPath,
                width: 150,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress != null) {
                    return const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  }
                  return GestureDetector(
                    onTap: () =>
                        context.push('/movie/${movie.id}', extra: movie),
                    child: FadeIn(child: child),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 5),

          Flexible(
            child: SizedBox(
              width: 150,
              child: Text(
                movie.title,
                style: const TextStyle(fontSize: 14),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),

          const SizedBox(height: 3),

          SizedBox(
            width: 150,
            height: 20,
            child: showReleaseDate
                ? // 👈 Mostrar fecha de estreno
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: Colors.blue.shade600,
                        size: 16,
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          '${movie.releaseDate.day}/${movie.releaseDate.month}/${movie.releaseDate.year}',
                          style: textStyles.bodySmall?.copyWith(
                            color: Colors.blue.shade600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )
                : showPopularityAndVote
                ? // 👈 Mostrar popularidad y calificación
                  Row(
                    children: [
                      Icon(
                        Icons.star_half_outlined,
                        color: Colors.yellow.shade800,
                        size: 16,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        movie.voteAverage.toStringAsFixed(1),
                        style: textStyles.bodyMedium?.copyWith(
                          color: Colors.yellow.shade800,
                        ),
                      ),
                      const Spacer(),
                      Flexible(
                        child: Text(
                          HumanFormats.humanReadableNumber(movie.popularity),
                          style: textStyles.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )
                : const SizedBox.shrink(), // 👈 No mostrar nada
          ),
        ],
      ),
    );
  }
}

class _CurrDate extends StatelessWidget {
  final String? place;
  final String? formateDate;

  const _CurrDate({this.place, this.formateDate});

  @override
  Widget build(BuildContext context) {
    final placeStyle = Theme.of(context).textTheme.titleMedium;

    return Container(
      padding: const EdgeInsets.only(top: 10),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          if (place != null) Text(place!, style: placeStyle),
          Spacer(),
          if (formateDate != null)
            FilledButton.tonal(onPressed: () {}, child: Text(formateDate!)),
        ],
      ),
    );
  }
}
