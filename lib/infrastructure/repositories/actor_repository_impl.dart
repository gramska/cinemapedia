import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/repositories/actors_repository.dart';
import 'package:cinemapedia/infrastructure/datasources/actor_moviedb_datasource_impl.dart';

class ActorRepositoryImpl implements ActorsRepository {

  final ActorMoviedbDatasourceImpl actorMoviedbDatasourceImpl;

  ActorRepositoryImpl({required this.actorMoviedbDatasourceImpl});

  @override
  Future<List<Actor>> getActorsByMovie(String movideId) {
    return actorMoviedbDatasourceImpl.getActorsByMovie(movideId);
  }
}