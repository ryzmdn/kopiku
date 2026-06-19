import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  final List<dynamic> _items = [];
  List<dynamic> get items => _items;
}
