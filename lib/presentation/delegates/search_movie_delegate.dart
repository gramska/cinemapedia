import 'dart:async';
import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';

typedef SearchMovieCollback = Future<List<Movie>> Function(String query);

class SearchMovieDelegate extends SearchDelegate<Movie?>{

  final SearchMovieCollback searchMovies;
  final StreamController<List<Movie>> debounceMovies = StreamController.broadcast(); //* Broadcast --> emite de varios subcriciones (listeners)
                                                                                     //* se redibuja el componente
  final StreamController<bool> isLoaindString = StreamController.broadcast();                                                                                     
  Timer? _debounceTimer;  //* Permite determinar un periodo de tiempo
  List<Movie> initialMovies;

  SearchMovieDelegate({
    required this.searchMovies, 
    required this.initialMovies
  });

  //* Funcion para emitir el resultado de la busqueda
  void _onQueryChange(String query){

    isLoaindString.add(true);

    if(_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();

    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {      
      final movies = await searchMovies(query);      
      debounceMovies.add(movies);
      initialMovies = movies;
      isLoaindString.add(false);
    });
  }

  void _cleanStreams() {
    debounceMovies.close();
  }

  //* Sobre escribimos el placeholder del buscador
  @override
  String get searchFieldLabel => 'Buscar película';

  //* Para representar una accion de la busqueda (limpiar)
  @override
  List<Widget>? buildActions(BuildContext context) {

    return [
      StreamBuilder(
        initialData: false,
        stream: isLoaindString.stream, 
        builder: (context, snapshot) {
          if(snapshot.data ?? false){
            return SpinPerfect( //* Animacion que tambien oculta el borra si no hay datos en el campo de busqueda
              duration: const Duration(seconds: 10),
              spins: 10,
              infinite: true,
              animate: query.isNotEmpty, //* Propiedad de animate_do para ocultar
              child: IconButton(
                icon: const Icon(Icons.refresh_rounded),
                onPressed: () => query = '' //* String del control que limpara la busqueda
              ),
            );
          }
          return FadeIn( //* Animacion que tambien oculta el borra si no hay datos en el campo de busqueda
            animate: query.isNotEmpty, //* Propiedad de animate_do para ocultar
            child: IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () => query = '' //* String del control que limpara la busqueda
            ),
          );
        },
      ) 
    ];
  }

  //* Componente para salir de la busqueda
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_ios_new_rounded),
      onPressed: () {
        _cleanStreams();
        close(context, null);
      }, //* Si uso esta opcion quiere decir que cancelo la busqueda(null)
    );
  }

  @override
  Widget buildResults(BuildContext context) {
     return _buildResultAndSuggetions();
  }

  //* Muestra la sigerencia de los resultados
  @override
  Widget buildSuggestions(BuildContext context) {
    _onQueryChange(query);
    return _buildResultAndSuggetions();
  }

  Widget _buildResultAndSuggetions() {
    return StreamBuilder(
      initialData: initialMovies,
      stream: debounceMovies.stream,
      builder: (context, snapshot){
        final movies = snapshot.data ?? [];
        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (BuildContext context, int index) => _MovieItem(
            movie: movies[index], 
            onMovieSeleted: (context, movie) {
              _cleanStreams();
              close(context, movie); //* Se envia la referencia del close para cerrar cuando se seleccion una pelicula
            }
          ),
        );
      },
    );
  }
}

class _MovieItem extends StatelessWidget {

  final Movie movie;
  final Function onMovieSeleted;

  const _MovieItem({
    required this.movie, 
    required this.onMovieSeleted
  });

  @override
  Widget build(BuildContext context) {

    final textStyle = Theme.of(context).textTheme;
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () => onMovieSeleted(context, movie),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
            //imagen
            SizedBox(
              width: size.width * 0.2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(movie.posterPath,
                loadingBuilder: (context, child, loadingProgress) => FadeIn(child: child))//* un efecto a la image "child"
              )
            ),
            const SizedBox(width: 10),
            //descripcion
            SizedBox(
              width: size.width * 0.7,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title, style: textStyle.titleMedium),
                  movie.overview.length > 180
                    ? Text('${movie.overview.substring(0,180)}...')
                    : Text(movie.overview),
                  Row(
                    children: [
                      Icon(Icons.star_half_rounded, color: Colors.yellow.shade800,),
                      const SizedBox(width: 5),
                      Text(HumanFormats.number(movie.voteAverage, 2),
                      style: textStyle.bodyMedium!.copyWith(color: Colors.yellow.shade900),)
                    ]
                  )
                ]
              )
            )
          ]
        )
      )
    );
  }
}