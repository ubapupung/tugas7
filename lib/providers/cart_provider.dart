import 'package:flutter/foundation.dart';
import 'package:kasirku/models/product_model.dart';

class CartProvider with ChangeNotifier {
  final List<ProductModel> _items = [];

  List<ProductModel> get items => List.unmodifiable(_items);

  void addToCart(ProductModel item) {
    final existingProduct = product(item.id);

    if (existingProduct != null) {
      existingProduct.qty += 1;
    } else {
      item.qty = 1;
      _items.add(item);
    }

    notifyListeners();
  }

  void removeFromCart(ProductModel item) {
    final existingProduct = product(item.id);
    if (existingProduct == null) return;

    if (existingProduct.qty > 1) {
      existingProduct.qty -= 1;
    } else {
      _items.remove(existingProduct);
      existingProduct.qty = 0;
    }

    notifyListeners();
  }

  ProductModel? product(String id) {
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  double productQty(String id) => product(id)?.qty ?? 0;

  double get totalPrice {
    return _items.fold(
      0,
      (total, item) => total + (item.price * item.qty),
    );
  }
}
