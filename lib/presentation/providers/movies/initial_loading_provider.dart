import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'movies_providers.dart';

//* Su resultado esta basado de otros provider (sera inmutable)

final initialLoadingProvider = Provider<bool>((ref) {

    final step1 = ref.watch(nowPlayingMoviesProvider).isEmpty;
    final step2 = ref.watch(pupularMoviesProvider).isEmpty;
    final step3 = ref.watch(upcomingMoviesProvider).isEmpty;
    final step4 = ref.watch(topRateMoviesProvider).isEmpty;

    if(step1 || step2 || step3 || step4 ) return true;
    return false;
});