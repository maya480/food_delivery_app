import 'dart:convert';

import 'package:food_delivery/model/favourite_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
class FavouriteStorage {
  static const String key = "favourites";

  Future<List<Favourite>> getFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(key);

    if (data == null) return [];

    List decoded = jsonDecode(data);

    return decoded.map((e) => Favourite.fromMap(e)).toList();
  }

  Future<void> saveFavourites(List<Favourite> list) async {
    final prefs = await SharedPreferences.getInstance();

    final String data =
        jsonEncode(list.map((e) => e.toMap()).toList());

    await prefs.setString(key, data);
  }

  Future<void> addFavourite(Favourite item) async {
    List<Favourite> list = await getFavourites();

    // تأكد ما يتكرر
    if (!list.any((e) => e.id == item.id)) {
      list.add(item);
    }

    await saveFavourites(list);
  }

  Future<void> removeFavourite(String id) async {
    List<Favourite> list = await getFavourites();

    list.removeWhere((e) => e.id.toString() == id);

    await saveFavourites(list);
  }
}