import 'package:flutter/material.dart';
import '../domain/repositories.dart';
import 'favorites_controller.dart';
import 'widgets.dart';

class FavoritesScreen extends StatelessWidget {
  final CharacterRepository repo;
  final FavoritesController favorites;
  const FavoritesScreen(
      {super.key, required this.repo, required this.favorites});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Избранное')),
        body: ListenableBuilder(
          listenable: favorites,
          builder: (_, __) => favorites.items.isEmpty
              ? const Center(child: Text('Пока пусто'))
              : ListView(children: [
                  for (final c in favorites.items)
                    CharacterTile(
                        key: ValueKey(c.id),
                        character: c,
                        repo: repo,
                        favorites: favorites),
                ]),
        ),
      );
}
