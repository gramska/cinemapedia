import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../providers.dart';

final actorsByMovieProvider = StateNotifierProvider<ActorsByMovieNotifier,Map<String,List<Actor>>>((ref){

  final actorsRepository = ref.watch(actorRepositoryProvider).getActorsByMovie;
  return ActorsByMovieNotifier(getActors: actorsRepository);  
});

typedef GetActorsCallback = Future<List<Actor>> Function(String movieId);

class ActorsByMovieNotifier extends StateNotifier<Map<String,List<Actor>>> {

  final GetActorsCallback getActors;
  
  ActorsByMovieNotifier({
    required this.getActors
  }): super({});

  Future<void> getActorsByMovie(String movieId) async {

    //* si la pelicula ya fue cargada no se hace nada
    if(state[movieId] != null) return;
    final List<Actor> actores = await getActors(movieId);
    state = {...state, movieId: actores};
  }  
}