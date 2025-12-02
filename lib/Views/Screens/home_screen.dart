import 'package:flutter/material.dart';
import 'package:responsi_124230026/Controllers/movie_controller.dart';
import 'package:responsi_124230026/Controllers/wishlist_controller.dart';
import 'package:responsi_124230026/Models/movie_model.dart';
import 'package:responsi_124230026/Views/detail_views.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MovieController movieController = MovieController();
  final WishlistController wishlistController = WishlistController();

  late Future<List<MovieModel>> _futureMovies;

  @override
  void initState() {
    super.initState();
    _futureMovies = movieController.fetchMovies();
  }

  String _mapValues(List<String>? value) {
    if (value == null || value.isEmpty) return '-';
    return value.take(3).join(', ');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // TextField(
        //   decoration: InputDecoration(
        //     hintText: 'Search...',
        //     prefixIcon: const Icon(Icons.search),
        //     border: OutlineInputBorder(
        //       borderRadius: BorderRadius.circular(12),
        //     ),
        //   ),
        // ),
        Expanded(
          child: FutureBuilder<List<MovieModel>>(
            future: _futureMovies,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return const Center(child: Text("Error loading data"));
              }

              final movies = snapshot.data ?? [];

              if (movies.isEmpty) {
                return const Center(child: Text("No data available"));
              }

              return ListView.separated(
                padding: const EdgeInsets.all(10),
                itemCount: movies.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final currentMovie = movies[index];
                  final isFav = wishlistController.isFavorite(
                    currentMovie.id,
                  );

                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              height: 80,
                              width: 60,
                              child: Image.network(
                                currentMovie.imgUrl,
                                fit: BoxFit.cover,
                                loadingBuilder: (_, child, progress) {
                                  if (progress == null) return child;
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
                                },
                                errorBuilder: (_, __, ___) =>
                                    const Center(child: Text("Error")),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: GestureDetector(
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DetailViews(movie: currentMovie),
                                  ),
                                );
                                setState(() {});
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    currentMovie.title,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Release: ${currentMovie.release_date}',
                                  ),
                                  Text(
                                    'Rating: ${currentMovie.rating}',
                                  ),
                                  Text(
                                    'Genre: ${_mapValues(currentMovie.genre)}',
                                  ),
                                ],
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              Icons.favorite,
                              color: isFav ? Colors.red : Colors.grey,
                            ),
                            onPressed: () async {
                              final wasFavorite =
                                  wishlistController.isFavorite(
                                currentMovie.id,
                              );

                              await wishlistController.toggleFavorite(
                                currentMovie,
                              );

                              setState(() {});

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    (wasFavorite
                                        ? 'Removed from favorites'
                                        : 'Added to favorites'),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
