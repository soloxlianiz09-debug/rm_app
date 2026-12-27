import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../domain/character.dart';
import '../domain/repositories.dart';
import 'character_model.dart';

class ApiCharacterRepository implements CharacterRepository {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://rickandmortyapi.com/api',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  @override
  Future<List<Character>> getCharacters(String name) async {
    try {
      final res = await _dio.get('/character',
          queryParameters: name.isEmpty ? null : {'name': name});
      return (res.data['results'] as List)
          .map((e) => characterFromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      // API отвечает 404, если по запросу никого нет
      if (e.response?.statusCode == 404) return [];
      rethrow;
    }
  }

  @override
  Future<Character> getCharacter(int id) async {
    final res = await _dio.get('/character/$id');
    return characterFromJson(res.data as Map<String, dynamic>);
  }
}

class PrefsFavoritesRepository implements FavoritesRepository {
  static const _key = 'favorites';

  @override
  Future<List<Character>> load() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? [])
        .map((s) => characterFromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> save(List<Character> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        _key, items.map((c) => jsonEncode(characterToJson(c))).toList());
  }
}
