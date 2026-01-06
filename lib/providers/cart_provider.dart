import 'package:flutter/foundation.dart';
import '../data/models/product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _itemsById = {};

  Map<String, CartItem> get itemsById => _itemsById;

  int get totalItems => _itemsById.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _itemsById.values
      .fold(0.0, (sum, item) => sum + (item.product.price * item.quantity));

  void add(Product product) {
    final existing = _itemsById[product.id];
    if (existing != null) {
      existing.quantity += 1;
    } else {
      _itemsById[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void removeOne(Product product) {
    final existing = _itemsById[product.id];
    if (existing == null) return;
    if (existing.quantity > 1) {
      existing.quantity -= 1;
    } else {
      _itemsById.remove(product.id);
    }
    notifyListeners();
  }

  void removeAll(Product product) {
    _itemsById.remove(product.id);
    notifyListeners();
  }

  void clear() {
    _itemsById.clear();
    notifyListeners();
  }
}


