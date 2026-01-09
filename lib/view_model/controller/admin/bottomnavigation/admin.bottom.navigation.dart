import 'package:flutter/material.dart';

class BottonNavigationBarForAdmin extends ChangeNotifier {
  int _navindex = 0;
  int get navindex => _navindex;
  void changeNavValue(value) {
    _navindex = value;
    notifyListeners();
  }
}
