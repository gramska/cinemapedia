import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';


//* Proveedor para cargar las pelicuas actuales
final nowPlayingMoviesProvider = StateNotifierProvider<MoviesNotifier,List<Movie>>((ref) {

  final fechMoreMovies = ref.watch(movieRepositoryProvider).getNowPlaying; //* Al no incluar parentesis se envia referencia 
                                                                           //* de la función pero aun no se invoca

  return MoviesNotifier(
    fetchMoreMovies: fechMoreMovies
  );
});

//* Proveedor para cargar las peliculas populares
final pupularMoviesProvider = StateNotifierProvider<MoviesNotifier,List<Movie>>((ref) {

  final fechMoreMovies = ref.watch(movieRepositoryProvider).getPopular; //* Al no incluar parentesis se envia referencia 
                                                                        //* de la función pero aun no se invoca
  return MoviesNotifier(
    fetchMoreMovies: fechMoreMovies
  );
});

//* Proveedor para cargar peliculas por salir
final upcomingMoviesProvider = StateNotifierProvider<MoviesNotifier,List<Movie>>((ref){
  final fechMoreMovies = ref.watch(movieRepositoryProvider).getUpComing;

  return MoviesNotifier(fetchMoreMovies: fechMoreMovies);
});

//* Proveedor para cargar peliculas populares
final topRateMoviesProvider = StateNotifierProvider<MoviesNotifier,List<Movie>>((ref){
  final fechMoreMovies = ref.watch(movieRepositoryProvider).getTopRated;

  return MoviesNotifier(fetchMoreMovies: fechMoreMovies);
});

//* Definicion un tipo de dato "Funcion" del tipo:
//* Future<List<Movie>> getNowPlaying({int page}) 
typedef MovieCallback = Future<List<Movie>> Function({int page});

class MoviesNotifier extends StateNotifier<List<Movie>> {

  int currentPage = 0;
  bool isLoaing = false;
  MovieCallback fetchMoreMovies;

  MoviesNotifier({
    required this.fetchMoreMovies
  }): super([]);

  Future<void> loadNextPage() async {
    
    //* Valida que no se esten cargando peliculas antes de pedir mas
    if(isLoaing) return;
    isLoaing = true;

    currentPage ++;
    final List<Movie> movies = await fetchMoreMovies(page: currentPage);
    state = [...state, ...movies];

    //* dejamos un tiempo de espera la renderizacion de los elemntos antes de pedir mas
    await Future.delayed(const Duration(milliseconds: 300));
    //* Una vez terminada la carga cambia estado para cargar posteriores
    isLoaing = false;
  }
}