import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/order.dart';
import '../models/order_item.dart';

class PosProvider with ChangeNotifier {
  List<Product> _products = [];
  List<Order> _orders = [];
  Map<String, OrderItem> _cartItems = {};

  List<Product> get products => [..._products];
  List<Order> get orders => [..._orders];
  Map<String, OrderItem> get cartItems => {..._cartItems};

  int get cartCount => _cartItems.values.fold(0, (sum, item) => sum + item.quantity);
  double get cartTotal => _cartItems.values.fold(0.0, (sum, item) => sum + item.total);

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void addToCart(Product product) {
    if (_cartItems.containsKey(product.id)) {
      _cartItems.update(
        product.id,
        (existingItem) => OrderItem(
          product: existingItem.product,
          quantity: existingItem.quantity + 1,
        ),
      );
    } else {
      _cartItems.putIfAbsent(
        product.id,
        () => OrderItem(product: product, quantity: 1),
      );
    }
    notifyListeners();
  }

  void clearCart() {
    _cartItems = {};
    notifyListeners();
  }

  void placeOrder() {
    if (_cartItems.isEmpty) return;

    final newOrder = Order(
      id: DateTime.now().toString(),
      items: _cartItems.values.toList(),
      date: DateTime.now(),
      status: OrderStatus.processing,
    );

    _orders.insert(0, newOrder);
    clearCart();
  }

  void markOrderAsCompleted(String id) {
    final index = _orders.indexWhere((o) => o.id == id);
    if (index >= 0) {
      final oldOrder = _orders[index];
      _orders[index] = Order(
        id: oldOrder.id,
        items: oldOrder.items,
        date: oldOrder.date,
        status: OrderStatus.completed,
      );
      notifyListeners();
    }
  }
}
