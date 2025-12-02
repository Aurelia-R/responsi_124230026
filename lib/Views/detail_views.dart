import 'package:flutter/material.dart';
import 'package:responsi_124230026/Controllers/wishlist_controller.dart';
import 'package:responsi_124230026/Models/movie_model.dart';

class DetailViews extends StatefulWidget {
  final MovieModel movie;

  const DetailViews({super.key, required this.movie});

  @override
  State<DetailViews> createState() => _DetailViewsState();
}

class _DetailViewsState extends State<DetailViews> {
  final WishlistController wishlistController = WishlistController();
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = wishlistController.isFavorite(widget.movie.id);
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;

    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        actions: [
          IconButton(
            icon: Icon(
              Icons.favorite,
              color: isFavorite ? Colors.red : Colors.white,
            ),
            onPressed: () async {
              await wishlistController.toggleFavorite(movie);

              setState(() {
                isFavorite = !isFavorite;
              });

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isFavorite
                        ? "Added to favorites"
                        : "Removed from favorites",
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IMAGE
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    movie.imgUrl,
                    height: 220,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                movie.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "Genre: ${movie.genre == null ? '-' : movie.genre!.join(', ')}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 12),

              Text(
                "Director: ${movie.director}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 5),

              Text(
                "Rating: ${movie.rating}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 5),

              Text(
                "Language: ${movie.language}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 5),

              Text(
                "Duration: ${movie.duration}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 20),

              const Text(
                "Description",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),

              const SizedBox(height: 8),

              Text(movie.description, style: const TextStyle(fontSize: 16)),

              const SizedBox(height: 20),

              const Text(
                "Cast",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),

              const SizedBox(height: 8),

              Text(
                movie.cast == null ? '-' : movie.cast!.join(', '),
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 20),

              Text(
                "Release date: ${movie.release_date}",
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 5),

              Text(
                "Created at: ${movie.created_at}",
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
