import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../../../configs/local_storage_sqflite/local_storage_sqflite.dart';
import '../../../../../configs/local_storage_sqflite/sqflite_model.dart';

class FavoritesProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _favorites = [];

  List<Map<String, dynamic>> get favorites => _favorites;

  FavoritesProvider() {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    try {
      final data = await LocalStorageSqfLite.getDataByKey('favorites');
      if (data != null && data.value.isNotEmpty) {
        final List decoded = jsonDecode(data.value);
        _favorites = List<Map<String, dynamic>>.from(decoded);
      }
      notifyListeners();
    } catch (e) {
      print('Error loading favorites: $e');
    }
  }

  Future<void> toggleFavorite(Map<String, dynamic> item) async {
    try {
      final exists = _favorites.any((fav) => fav['title'] == item['title']);

      if (exists) {
        _favorites.removeWhere((fav) => fav['title'] == item['title']);
      } else {
        _favorites.add(item);
      }

      await LocalStorageSqfLite.insertData(
        Data(key: 'favorites', value: jsonEncode(_favorites)),
      );

      notifyListeners();
    } catch (e) {
      print('Error toggling favorite: $e');
    }
  }

  bool isFavorite(String title) {
    return _favorites.any((fav) => fav['title'] == title);
  }

  Future<void> clearFavorites() async {
    try {
      _favorites = [];
      await LocalStorageSqfLite.insertData(
        Data(key: 'favorites', value: jsonEncode(_favorites)),
      );
      notifyListeners();
    } catch (e) {
      print('Error clearing favorites: $e');
    }
  }
}
