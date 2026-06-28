import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchMoviesProvider = StateNotifierProvider<SearchMoviesProvider,List<Movie>>((ref) {
  
  final searchMovies = ref.watch(movieRepositoryProvider).searchMovies;
  return SearchMoviesProvider(searchMovies: searchMovies, ref: ref);
});

typedef SeachMoviesCallBack = Future<List<Movie>> Function(String query);

class SearchMoviesProvider extends StateNotifier<List<Movie>> {

  final SeachMoviesCallBack searchMovies;
  final Ref ref;
  
  SearchMoviesProvider({
    required this.searchMovies, 
    required this.ref
  }): super([]);

  Future<List<Movie>> searchMoviesByQuery(String query) async {

    List<Movie> movies = await searchMovies(query);
    ref.read(searchQueryProvider.notifier).update((state) => query);
    state = movies;

    return state;
  }

}