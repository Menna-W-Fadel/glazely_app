import 'dart:convert';
import 'package:glazely/home/view/tabs/cart/model/cart_item.dart';
import 'package:shared_preferences/shared_preferences.dart';


class CartService {
  static const String key = "cart_items";

  static Future<List<CartItem>> getCart() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> data = prefs.getStringList(key) ?? [];

    return data.map((e) => CartItem.fromJson(jsonDecode(e))).toList();
  }

  static Future<void> _saveCart(List<CartItem> cart) async {
    final prefs = await SharedPreferences.getInstance();
    final data = cart.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(key, data);
  }

  static Future<void> addToCart(int id) async {
    final cart = await getCart();

    final index = cart.indexWhere((item) => item.id == id);

    if (index != -1) {
      cart[index].quantity++; 
    } else {
      cart.add(CartItem(id: id, quantity: 1));
    }

    await _saveCart(cart);
  }

  static Future<void> removeFromCart(int id) async {
    final cart = await getCart();
    cart.removeWhere((item) => item.id == id);
    await _saveCart(cart);
  }

  static Future<void> updateQuantity(int id, int quantity) async {
    final cart = await getCart();

    final index = cart.indexWhere((item) => item.id == id);

    if (index != -1) {
      cart[index].quantity = quantity;
    }

    await _saveCart(cart);
  }

  static Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}