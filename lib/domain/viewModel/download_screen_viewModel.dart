import 'package:flutter/material.dart';

class DownloadViewModel extends ChangeNotifier {
  factory DownloadViewModel.instance() {
    return _internal;
  }

  DownloadViewModel.internal();

  static final DownloadViewModel _internal = DownloadViewModel.internal();
}
