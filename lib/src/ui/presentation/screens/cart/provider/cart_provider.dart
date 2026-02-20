import 'dart:convert';
import 'package:flutter/material.dart';
import '../../../../../configs/local_storage_sqflite/local_storage_sqflite.dart';
import '../../../../../configs/local_storage_sqflite/sqflite_model.dart';

class CartProvider extends ChangeNotifier {
  List<Map<String, String>> _items = [];

  List<Map<String, String>> get items => _items;

  // Load cart items from SQLite database
  Future<void> loadCartFromDB() async {
    await LocalStorageSqfLite.initDatabase();
    final data = await LocalStorageSqfLite.getDataByKey('cart_items');
    if (data != null) {
      final List decoded = jsonDecode(data.value);
      _items = decoded
          .map<Map<String, String>>((e) => Map<String, String>.from(e))
          .toList();
      notifyListeners();
    }
  }

  // Add item to cart and save to DB
  Future<void> addToCart(Map<String, String> item) async {
    _items.add(item);
    await _saveCartToDB();
    notifyListeners();
  }

  // Remove item from cart and save to DB
  Future<void> removeFromCart(int index) async {
    _items.removeAt(index);
    await _saveCartToDB();
    notifyListeners();
  }

  // Clear all items in cart
  Future<void> clearCart() async {
    _items.clear();
    await _saveCartToDB();
    notifyListeners();
  }

  // Save current cart to DB
  Future<void> _saveCartToDB() async {
    final jsonString = jsonEncode(_items);
    await LocalStorageSqfLite.insertData(
      Data(key: 'cart_items', value: jsonString),
    );
  }
}
