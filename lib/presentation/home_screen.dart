import 'package:flutter/material.dart';
import '../domain/character.dart';
import '../domain/repositories.dart';
import 'favorites_controller.dart';
import 'favorites_screen.dart';
import 'widgets.dart';

class HomeScreen extends StatefulWidget {
  final CharacterRepository repo;
  final FavoritesController favorites;
  const HomeScreen({super.key, required this.repo, required this.favorites});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _query = '';
  late Future<List<Character>> _future = widget.repo.getCharacters(_query);

  void _search(String value) => setState(() {
        _query = value.trim();
        _future = widget.repo.getCharacters(_query);
      });

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Рик и Морти'), actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => FavoritesScreen(
                    repo: widget.repo, favorites: widget.favorites),
              ),
            ),
          ),
        ]),
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Имя персонажа, затем Enter',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onSubmitted: _search,
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Character>>(
              future: _future,
              builder: (_, snap) {
                if (snap.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snap.hasError) {
                  return ErrorView(onRetry: () => _search(_query));
                }
                final list = snap.data!;
                if (list.isEmpty) {
                  return const Center(child: Text('Ничего не найдено'));
                }
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (_, i) => CharacterTile(
                    character: list[i],
                    repo: widget.repo,
                    favorites: widget.favorites,
                  ),
                );
              },
            ),
          ),
        ]),
      );
}
