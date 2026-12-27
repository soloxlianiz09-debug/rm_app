import 'package:flutter/material.dart';
import '../domain/character.dart';
import '../domain/repositories.dart';
import 'favorites_controller.dart';
import 'widgets.dart';

class DetailScreen extends StatefulWidget {
  final int id;
  final CharacterRepository repo;
  final FavoritesController favorites;
  const DetailScreen(
      {super.key,
      required this.id,
      required this.repo,
      required this.favorites});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late Future<Character> _future = widget.repo.getCharacter(widget.id);

  @override
  Widget build(BuildContext context) => FutureBuilder<Character>(
        future: _future,
        builder: (context, snap) {
          final done = snap.connectionState == ConnectionState.done;
          final c = done ? snap.data : null;
          Widget body = const Center(child: CircularProgressIndicator());
          if (done && snap.hasError) {
            body = ErrorView(
              onRetry: () => setState(() {
                _future = widget.repo.getCharacter(widget.id);
              }),
            );
          } else if (c != null) {
            body = ListView(padding: const EdgeInsets.all(16), children: [
              Center(child: characterImage(c.image, size: 260)),
              const SizedBox(height: 16),
              Text(c.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                  textAlign: TextAlign.center),
              const SizedBox(height: 16),
              Text('Вид: ${c.species}'),
              Text('Пол: ${c.gender}'),
              Text('Происхождение: ${c.origin}'),
              Text('Местоположение: ${c.location}'),
            ]);
          }
          return Scaffold(
            appBar: AppBar(title: const Text('Персонаж'), actions: [
              if (c != null)
                FavoriteButton(character: c, favorites: widget.favorites),
            ]),
            body: body,
          );
        },
      );
}
