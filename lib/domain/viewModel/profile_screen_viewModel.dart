import 'package:flutter/material.dart';

class ProfileViewModel extends ChangeNotifier {
  factory ProfileViewModel.instance() {
    return _internal;
  }

  ProfileViewModel.internal();

  static final ProfileViewModel _internal = ProfileViewModel.internal();
}
