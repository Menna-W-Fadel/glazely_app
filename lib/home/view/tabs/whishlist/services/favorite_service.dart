import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String key = "favorite_ids";

  static Future<List<int>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> ids = prefs.getStringList(key) ?? [];

    return ids.map((e) => int.parse(e)).toList();
  }

  // Toggle favorite 
  static Future<void> toggleFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> ids = prefs.getStringList(key) ?? [];

    if (ids.contains(id.toString())) {
      ids.remove(id.toString()); 
    } else {
      ids.add(id.toString()); 
    }

    await prefs.setStringList(key, ids);
  }
}