import 'character.dart';

abstract class CharacterRepository {
  Future<List<Character>> getCharacters(String name);
  Future<Character> getCharacter(int id);
}

abstract class FavoritesRepository {
  Future<List<Character>> load();
  Future<void> save(List<Character> items);
}
