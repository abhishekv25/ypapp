import 'package:flutter/material.dart';


class AppState extends ChangeNotifier {
  int currentIndex = 0;
  void setIndex(int i) {
    currentIndex = i;
    notifyListeners();
  }
}