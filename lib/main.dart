import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:southsea_cinema/views/movie_listing.dart';

void main() {
  runApp(const SouthseaCinemaApp());
}

class SouthseaCinemaApp extends StatelessWidget {
  const SouthseaCinemaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: cinemaBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: cinemaBrand,
          brightness: Brightness.dark,
          primary: cinemaBrand,
          surface: cinemaSurface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: cinemaSurface,
          iconTheme: IconThemeData(color: cinemaBrand),
          titleTextStyle: cinemaHeaderStyle,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeView(),
        '/listing': (context) => const _FirstMovieListingView(),
        '/basket': (context) => const BasketView(),
        '/settings': (context) => const _PlaceholderPage(title: 'Settings'),
      },
    );
  }
}

class _FirstMovieListingView extends StatefulWidget {
  const _FirstMovieListingView();

  @override
  State<_FirstMovieListingView> createState() => _FirstMovieListingViewState();
}

class _FirstMovieListingViewState extends State<_FirstMovieListingView> {
  late final Future<List<Movie>> _moviesFuture;

  @override
  void initState() {
    super.initState();
    _moviesFuture = MovieRepository().loadMoviesFromAsset();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Movie>>(
      future: _moviesFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _MovieRouteMessage(
            message: 'Unable to load movies: ${snapshot.error}',
          );
        }
        if (!snapshot.hasData) {
          return const _MovieRouteMessage(
            message: '',
            loading: true,
          );
        }

        final movies = snapshot.data!;
        if (movies.isEmpty) {
          return const _MovieRouteMessage(message: 'No movies available.');
        }
        return MovieListing(movie: movies.first);
      },
    );
  }
}

class _MovieRouteMessage extends StatelessWidget {
  final String message;
  final bool loading;

  const _MovieRouteMessage({
    required this.message,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(appTitle)),
      body: Center(
        child: loading ? const CircularProgressIndicator() : Text(message),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final String title;

  const _PlaceholderPage({required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text(title)),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const SouthseaCinemaApp();
  }
}
