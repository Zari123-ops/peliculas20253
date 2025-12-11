import 'package:flutter/material.dart';
import 'package:peliculas20253/provider/movies_provider.dart';
import 'package:peliculas20253/widgets/card_swiper.dart';
import 'package:peliculas20253/widgets/movie_slider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final moviesProvider = Provider.of<MoviesProvider>(
      context,
    ); // Estamos haciendo una instancia de MoviesProvider
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search_off_outlined),
          ),
        ],
        title: const Center(child: Text('Peliculas en cine')),
      ),
      body: Column(
        children: [
          CardSwiper(movies: moviesProvider.onDisplayMovies),
          MovieSlider(movies: moviesProvider.popularMovies),
        ],
      ),
    );
  }
}
