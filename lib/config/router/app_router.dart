
import 'package:cinemapedia/presentation/screends/screens.dart';
import 'package:go_router/go_router.dart';
import 'package:cinemapedia/presentation/views/views.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(childView: HomeView()),
      routes: [       //* Ruta hija ya que estan realcionadas las pantallas
        GoRoute(
          path: '/movie/:id', //* se quita el "/" inicial, ya que lo provee el padre
          name: MovieScreen.name,
          builder: (context, state) {
            final movieId = state.pathParameters['id'] ?? 'no-id'; //* Obtener el id que se usara
            return MovieScreen(movieId: movieId);
          },
        )
      ]
    ),
    //! Se paso como ruta hija (dentro de la pantalla de arriba)
    // GoRoute(
    //   path: '/movie/:id',
    //   name: MovieScreen.name,
    //   builder: (context, state) {
    //     final movieId = state.pathParameters['id'] ?? 'no-id'; //* Obtener el id de la pantalla usara
    //     return MovieScreen(movieId: movieId);
    //   },
    // )
  ]
);