import 'package:flutter/foundation.dart';
import '../domain/character.dart';
import '../domain/repositories.dart';

class FavoritesController extends ChangeNotifier {
  final FavoritesRepository _repo;
  List<Character> items = [];

  FavoritesController(this._repo);

  Future<void> load() async {
    items = await _repo.load();
    notifyListeners();
  }

  bool contains(int id) => items.any((c) => c.id == id);

  Future<void> toggle(Character c) async {
    items = contains(c.id)
        ? items.where((e) => e.id != c.id).toList()
        : [...items, c];
    notifyListeners();
    await _repo.save(items);
  }
}
