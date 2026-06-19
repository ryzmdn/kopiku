import 'package:flutter/material.dart';
import 'package:kopiku/models/menu_model.dart';
import 'package:kopiku/services/firestore_service.dart';

class MenuProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<MenuModel> _filteredMenus = [];
  String _searchQuery = '';

  List<MenuModel> get menus => _searchQuery.isEmpty ? _menus : _filteredMenus;

  void searchMenu(String query) {
    _searchQuery = query;
    _filteredMenus = _menus
        .where((menu) => menu.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    notifyListeners();
  }
  bool get isLoading => _isLoading;

  MenuProvider() {
    _fetchMenus();
  }

  void _fetchMenus() {
    _isLoading = true;
    _firestoreService.getMenus().listen((data) {
      _menus = data;
      _isLoading = false;
      notifyListeners();
    });
  }

  List<MenuModel> getByCategory(String category) {
    return _menus.where((item) => item.category == category).toList();
  }

  List<String> get categories {
    return _menus.map((item) => item.category).toSet().toList();
  }
}