import 'package:flutter/foundation.dart';
import 'models/product.dart';

/// A tiny in-memory cart shared across screens. A [ValueListenable] so the UI
/// (and widget tests) can react to changes deterministically.
class Cart {
  Cart._();
  static final Cart instance = Cart._();

  final ValueNotifier<List<Product>> items = ValueNotifier<List<Product>>([]);

  void add(Product product) {
    items.value = [...items.value, product];
  }

  double get total =>
      items.value.fold(0.0, (sum, product) => sum + product.price);

  /// Test helper: reset to an empty cart between tests.
  void clear() {
    items.value = [];
  }
}
