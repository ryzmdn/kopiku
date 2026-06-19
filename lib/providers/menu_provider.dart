import 'package:flutter/material.dart';

class MenuProvider extends ChangeNotifier {
  final List<dynamic> _menuItems = [];
  List<dynamic> get menuItems => _menuItems;
}
