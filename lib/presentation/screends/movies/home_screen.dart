import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {

  static const name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: _Homeiew(),
      ),
      bottomNavigationBar: CustomBottomNavigation(),
    );
  }
}

class _Homeiew extends ConsumerStatefulWidget {

  const _Homeiew();

  @override
  ConsumerState<_Homeiew> createState() => _HomeiewState();
   
  //* Tambien podira quedar la declaracion de arriba
  //* como una estancia de su clase
  //  @override
  // _HomeiewState createState() => _HomeiewState();
}

class _HomeiewState extends ConsumerState<_Homeiew> {

  @override
  void initState() {
    super.initState();

    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
    ref.read(pupularMoviesProvider.notifier).loadNextPage();
    ref.read(upcomingMoviesProvider.notifier).loadNextPage();
    ref.read(topRateMoviesProvider.notifier).loadNextPage();
  }

  @override
  Widget build(BuildContext context) {

    final initialLoading = ref.watch(initialLoadingProvider);

    if(initialLoading) return const FullScreenLoader();

    final slideShowMovies = ref.watch(moviesSlideshowProvider);
    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);
    final popularMovies = ref.watch(pupularMoviesProvider);
    final upComingMovies = ref.watch(upcomingMoviesProvider);
    final topRateMovies = ref.watch(topRateMoviesProvider);

    //! se puede usar [visibility] para ocultar widgets mientas esta cargando

    return CustomScrollView(
      slivers: [
        const SliverAppBar(
          floating: true,
          flexibleSpace: FlexibleSpaceBar(
            title: CustomAppbar(),
            titlePadding: EdgeInsets.all(0),
            
          )
        ),
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              return Column(
                children: [
                  MoviesSlideshow(movies: slideShowMovies),
                  MovieHorizontalListview(
                    movies: nowPlayingMovies,
                    title: 'En Cines',
                    subTitle: 'Junio',
                    // loadNextPage: (){ ref.read(nowPlayingMoviesProvider.notifier).loadNextPage(); },
                    loadNextPage: () => ref.read(nowPlayingMoviesProvider.notifier).loadNextPage(), //* Mandamos la funcion al hijo
                  ),
                  MovieHorizontalListview(
                    movies: upComingMovies,
                    title: 'Próximamente',
                    subTitle: 'Este mes',
                    // loadNextPage: (){ ref.read(nowPlayingMoviesProvider.notifier).loadNextPage(); },
                    loadNextPage: () => ref.read(upcomingMoviesProvider.notifier).loadNextPage(), //* Mandamos la funcion al hijo
                  ),
                  MovieHorizontalListview(
                    movies: popularMovies,
                    title: 'Populares',
                    // subTitle: 'Este mes',
                    // loadNextPage: (){ ref.read(nowPlayingMoviesProvider.notifier).loadNextPage(); },
                    loadNextPage: () => ref.read(pupularMoviesProvider.notifier).loadNextPage(), //* Mandamos la funcion al hijo
                  ),
                  MovieHorizontalListview(
                    movies: topRateMovies,
                    title: 'Mejor calificadas',
                    subTitle: 'De todos los tiempos',
                    // loadNextPage: (){ ref.read(nowPlayingMoviesProvider.notifier).loadNextPage(); },
                    loadNextPage: () => ref.read(topRateMoviesProvider.notifier).loadNextPage(), //* Mandamos la funcion al hijo
                  )
                ],
              );
            },
            childCount: 1
          )
        )
      ]
    );
  }
}