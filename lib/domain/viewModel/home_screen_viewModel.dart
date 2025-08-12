import 'package:flutter/material.dart';

class HomeViewModel extends ChangeNotifier {
  factory HomeViewModel.instance() {
    return _internal;
  }

  HomeViewModel.internal();

  static final HomeViewModel _internal = HomeViewModel.internal();

  int currentIndex = 0;

  void incrementIndex(int idx) {
    currentIndex = idx;
    notifyListeners();
  }
}
