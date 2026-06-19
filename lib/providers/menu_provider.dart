import 'package:flutter/material.dart';
import 'package:kopiku/models/menu_model.dart';
import 'package:kopiku/services/firestore_service.dart';

class MenuProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  List<MenuModel> _menus = [];
  List<MenuModel> _filteredMenus = [];
  String _searchQuery = '';
  bool _isLoading = false;

  List<MenuModel> get menus => _searchQuery.isEmpty ? _menus : _filteredMenus;
  bool get isLoading => _isLoading;

  void searchMenu(String query) {
    _searchQuery = query;
    _filteredMenus = _menus
        .where((menu) => menu.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
    notifyListeners();
  }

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
