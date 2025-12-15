import 'package:cinemapedia_220296_/presentation/providers/providers.dart';
import 'package:cinemapedia_220296_/presentation/search/movie_search_delegate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.movie_outlined, color: colors.primary, size: 24),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Cinemapedia',
                          style: titleStyle?.copyWith(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: colors.primary,
                            letterSpacing: 0.3,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              IconButton(
                onPressed: () {
                  final repo = ref.read(movieRepositoryProvider);
                  final lastQuery = ref.read(lastSearchProvider);

                  showSearch(
                    context: context,
                    delegate: MovieSearchDelegate(
                      repo,
                      onQuerySaved: (q) =>
                          ref.read(lastSearchProvider.notifier).setQuery(q),
                    ),
                    query: lastQuery,
                  );
                },
                icon: const Icon(Icons.search),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
