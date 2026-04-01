// import 'package:food_delivery/model/cart_data.dart';
import 'package:food_delivery/model/cart_food.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
// import 'cart_food.dart'; // تأكد أنك استوردت CartFood

class CartStorage {
  static const String cartKey = 'cart_items';

  /// جلب السلة
  Future<List<CartFood>> getCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(cartKey);
    if (jsonString == null) return [];

    List<dynamic> decoded = jsonDecode(jsonString);

    // هنا نتأكد أن كل عنصر Map
    List<CartFood> cart = decoded.map((e) {
      if (e is String) {
        // لو كل عنصر String، نفك الـ JSON لكل عنصر
        return CartFood.fromMap(jsonDecode(e));
      } else if (e is Map<String, dynamic>) {
        return CartFood.fromMap(e);
      } else {
        throw Exception("Invalid cart item type");
      }
    }).toList();

    return cart;
  }

  /// حفظ السلة
  Future<void> saveCartItems(List<CartFood> cart) async {
    final prefs = await SharedPreferences.getInstance();
    final String jsonString = jsonEncode(
      cart.map((item) => item.toMap()).toList(),
    );
    await prefs.setString(cartKey, jsonString);
  }

  /// إضافة عنصر للسلة
  Future<List<CartFood>> addToCart(CartFood food) async {
    List<CartFood> cart = await getCart();
    int index = cart.indexWhere((item) => item.name == food.name);

    if (index != -1) {
      CartFood existing = cart[index];
      cart[index] = existing.copyWith(
        quantity: existing.quantity + food.quantity,
      );
    } else {
      cart.add(food);
    }

    await saveCartItems(cart);
    return cart;
  }

  /// إزالة عنصر حسب index
  Future<List<CartFood>> removeFromCart(int index) async {
    List<CartFood> cart = await getCart();

    cart.removeAt(index);
    await saveCartItems(cart);

    return cart;
  }
Future<void> updateQuantity(int id, int newQuantity) async {
  final cart = await getCart();

  final index = cart.indexWhere((item) => item.id == id);

  if (index != -1) {
    cart[index] = cart[index].copyWith(quantity: newQuantity);
    await saveCartItems(cart);
  }
}

/// زيادة كمية عنصر
Future<void> incrementQuantity(String id) async {
  final items = await getCart();

  final index = items.indexWhere((e) => e.id == id);
  if (index != -1) {
    items[index] = items[index].copyWith(quantity: items[index].quantity + 1);
  }

  await saveCartItems(items);
}

  /// إنقاص كمية عنصر
  Future<List<CartFood>> decrementQuantity(int index) async {
    List<CartFood> cart = await getCart();
    if (index >= 0 && index < cart.length) {
      if (cart[index].quantity > 1) {
        cart[index] = cart[index].copyWith(quantity: cart[index].quantity - 1);
      } else {
        cart.removeAt(index);
      }
      await saveCartItems(cart);
    }
    return cart;
  }

  /// مسح كامل السلة
  Future<List<CartFood>> clearCart() async {
    await saveCartItems([]);
    return [];
  }
}
