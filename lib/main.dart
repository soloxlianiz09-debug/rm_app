import 'package:flutter/material.dart';
import 'data/repositories_impl.dart';
import 'presentation/favorites_controller.dart';
import 'presentation/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final favorites = FavoritesController(PrefsFavoritesRepository())..load();
  runApp(MaterialApp(
    title: 'Рик и Морти',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
    home: HomeScreen(repo: ApiCharacterRepository(), favorites: favorites),
  ));
}
