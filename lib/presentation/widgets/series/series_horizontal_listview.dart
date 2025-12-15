import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia_220296_/domain/entities/tv_serie.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class SerieHorizontalListview extends StatefulWidget {
  final List<TvSerie> series;
  final String? title;
  final String? subTitle;
  final VoidCallback? loadNextPage;
  final bool showAirDate;

  const SerieHorizontalListview({
    super.key, 
    required this.series, 
    this.title, 
    this.subTitle, 
    this.loadNextPage, 
    this.showAirDate = false
  });

  @override
  State<SerieHorizontalListview> createState() => _SerieHorizontalListviewState();
}

class _SerieHorizontalListviewState extends State<SerieHorizontalListview> {
  final scrollController = ScrollController();

  @override 
  void initState(){
    super.initState();
    scrollController.addListener((){
      if(widget.loadNextPage == null) return;
      if(scrollController.position.pixels +200>= scrollController.position.maxScrollExtent){
        widget.loadNextPage!();
      }
    });
  }

  @override
  void dispose(){
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 370,
      child: Column(
        children: [
          if(widget.title != null || widget.subTitle != null)
          _TitleSection(title: widget.title, subTitle: widget.subTitle),

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: widget.series.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index){
                return _SerieCard(
                  serie: widget.series[index],
                  showAirDate: widget.showAirDate,
                );
              }
            )
          )
        ],
      ),
    );
  }
}

class _SerieCard extends StatelessWidget {
  final TvSerie serie;
  final bool showAirDate;

  const _SerieCard({
    required this.serie,
    this.showAirDate = false,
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
                serie.posterPath,
                width: 150,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress != null){
                    return const Padding(
                      padding: EdgeInsets.all(8.0), 
                      child: CircularProgressIndicator(strokeWidth: 2)
                    );
                  }
                  return GestureDetector(
                    onTap: () => context.push('/serie/${serie.id}'),
                    child: FadeIn(child: child),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 5),
          
          // Título
          Flexible(
            child: SizedBox(
              width: 150,
              child: Text(
                serie.name,  
                style: const TextStyle(fontSize: 14),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),

          const SizedBox(height: 3),

          // Fecha o rating
          SizedBox(
            width: 150,
            height: 20, 
            child: showAirDate 
              ? Row(
                  children: [
                    Icon(Icons.calendar_today, color: Colors.grey.shade600, size: 16),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        DateFormat('dd MMM', 'es_ES').format(serie.firstAirDate),
                        style: textStyles.bodyMedium?.copyWith(color: Colors.grey.shade600),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Icon(Icons.star_half_outlined, color: Colors.yellow.shade800, size: 16), 
                    const SizedBox(width: 3),
                    Text( 
                      serie.voteAverage.toStringAsFixed(1), 
                      style: textStyles.bodyMedium?.copyWith(color: Colors.yellow.shade800),
                    ),
                    const Spacer(),
                    Text(
                      '${serie.numberOfSeasons} T', 
                      style: textStyles.bodySmall,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
          ),
        ],
      ),
    );
  }
}

class _TitleSection extends StatelessWidget {
  final String? title;
  final String? subTitle;

  const _TitleSection({
    this.title,
    this.subTitle
  });

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return Container(
      padding: const EdgeInsets.only(top: 10),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          if(title != null)
            Text(title!, style: titleStyle),
          const Spacer(),
          if(subTitle != null)
          FilledButton.tonal(onPressed: (){}, child: Text(subTitle!))
        ],
      ),
    );
  }
}