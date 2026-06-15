import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/repositories/actors_repositorie.dart';
import 'package:cinemapedia/infrastructure/datasources/actor_moviedb_datasource_impl.dart';

class ActorMoviedbRepositoryImpl implements ActorsRepositorie{

  final ActorMoviedbDatasourceImpl actorMoviedbDatasourceImpl;

  ActorMoviedbRepositoryImpl({required this.actorMoviedbDatasourceImpl});

  @override
  Future<List<Actor>> getActorsByMovie(String movideId) {
    return actorMoviedbDatasourceImpl.getActorsByMovie(movideId);
  }
}