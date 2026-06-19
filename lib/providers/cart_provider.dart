import 'package:flutter/material.dart';
import 'package:kopiku/models/cart_model.dart';
import 'package:kopiku/models/order_model.dart';
import 'package:kopiku/services/firestore_service.dart';

class CartProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<CartModel> _items = [];
  bool _isLoading = false;

  List<CartModel> get items => _items;
  bool get isLoading => _isLoading;

  double get totalPrice {
    return _items.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  void fetchCart(String userId) {
    _firestoreService.getCart(userId).listen((data) {
      _items = data;
      notifyListeners();
    });
  }

  Future<void> addToCart(String userId, CartModel item) async {
    await _firestoreService.addToCart(userId, item);
  }

  Future<void> updateQuantity(String userId, int index, int quantity) async {
    await _firestoreService.updateCartItem(userId, index, quantity);
  }

  Future<void> checkout(OrderModel order) async {
    _isLoading = true;
    notifyListeners();
    try {
      await _firestoreService.placeOrder(order);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}