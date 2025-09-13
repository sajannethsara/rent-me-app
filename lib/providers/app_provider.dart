import 'package:flutter/material.dart';

class AppProvider with ChangeNotifier {
  // Example state variable
  String _appTitle = "Rent Me";

  String get appTitle => _appTitle;

  void setAppTitle(String title) {
    _appTitle = title;
    notifyListeners();
  }
}