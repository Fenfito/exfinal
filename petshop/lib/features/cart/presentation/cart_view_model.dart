import 'package:flutter/material.dart';
import 'package:petshop/features/cart/domain/cart_item.dart';
import 'package:petshop/features/products/domain/product.dart';

class CartViewModel extends ChangeNotifier {
  final List<CartItem> items = [];

  double get total => items.fold(0.0, (sum, item) => sum + item.subtotal);

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  /// Adds a product, merging with an existing line and respecting stock.
  void add(Product product, int quantity) {
    final int index = items.indexWhere((e) => e.product.id == product.id);

    if (index == -1) {
      items.add(CartItem(
        product: product,
        quantity: quantity.clamp(1, product.stock),
      ));
    } else {
      final int newQuantity =
          (items[index].quantity + quantity).clamp(1, product.stock);
      items[index] = items[index].copyWith(quantity: newQuantity);
    }
    notifyListeners();
  }

  void increment(String productId) {
    final int index = items.indexWhere((e) => e.product.id == productId);
    if (index == -1) return;

    if (items[index].quantity < items[index].product.stock) {
      items[index] = items[index].copyWith(quantity: items[index].quantity + 1);
      notifyListeners();
    }
  }

  void decrement(String productId) {
    final int index = items.indexWhere((e) => e.product.id == productId);
    if (index == -1) return;

    if (items[index].quantity > 1) {
      items[index] = items[index].copyWith(quantity: items[index].quantity - 1);
      notifyListeners();
    }
  }

  void remove(String productId) {
    items.removeWhere((e) => e.product.id == productId);
    notifyListeners();
  }
}
