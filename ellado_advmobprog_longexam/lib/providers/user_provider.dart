import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String _userName = "Guest";

  // Getter to retrieve the current name
  String get userName => _userName;

  // update the name and notify all listeners
  void setUserName(String name) {
    _userName = name;
    notifyListeners();
  }
}