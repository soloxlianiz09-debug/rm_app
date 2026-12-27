import 'package:flutter/material.dart';
import '../domain/character.dart';
import '../domain/repositories.dart';
import 'detail_screen.dart';
import 'favorites_controller.dart';

Widget characterImage(String url, {double size = 56}) => ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Icon(Icons.person, size: size),
      ),
    );

class ErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const ErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Не удалось загрузить данные'),
          const SizedBox(height: 12),
          FilledButton(onPressed: onRetry, child: const Text('Повторить')),
        ]),
      );
}

class FavoriteButton extends StatelessWidget {
  final Character character;
  final FavoritesController favorites;
  const FavoriteButton(
      {super.key, required this.character, required this.favorites});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: favorites,
        builder: (_, __) => IconButton(
          icon: Icon(favorites.contains(character.id)
              ? Icons.favorite
              : Icons.favorite_border),
          onPressed: () => favorites.toggle(character),
        ),
      );
}

class CharacterTile extends StatelessWidget {
  final Character character;
  final CharacterRepository repo;
  final FavoritesController favorites;
  const CharacterTile(
      {super.key,
      required this.character,
      required this.repo,
      required this.favorites});

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: ListTile(
          leading: characterImage(character.image),
          title: Text(character.name),
          subtitle: Text('Статус: ${character.status}'),
          trailing:
              FavoriteButton(character: character, favorites: favorites),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailScreen(
                  id: character.id, repo: repo, favorites: favorites),
            ),
          ),
        ),
      );
}
