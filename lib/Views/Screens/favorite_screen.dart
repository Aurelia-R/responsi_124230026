import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:responsi_124230026/Controllers/wishlist_controller.dart';
import 'package:responsi_124230026/Models/movie_model.dart';
import 'package:responsi_124230026/Views/detail_views.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final WishlistController wishlistController = WishlistController();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box<MovieModel>>(
      valueListenable: Hive.box<MovieModel>('wishlistBox').listenable(),
      builder: (context, box, _) {
        final favorites = box.values.toList();

        if (favorites.isEmpty) {
          return const Center(child: Text("Belum ada favorit nih"));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: favorites.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final movie = favorites[index];

            return Slidable(
              key: ValueKey(movie.id),
              endActionPane: ActionPane(
                motion: const ScrollMotion(),
                children: [
                  SlidableAction(
                    onPressed: (_) async {
                      await wishlistController.removeFavorite(movie.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("${movie.title} removed from wishlist"),
                        ),
                      );
                    },
                    icon: Icons.delete,
                    label: 'Delete',
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ],
              ),
              child: Card(
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailViews(movie: movie),
                      ),
                    );
                  },
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      movie.imgUrl,
                      height: 50,
                      width: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text(movie.title),
                  subtitle: Text(movie.rating),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
