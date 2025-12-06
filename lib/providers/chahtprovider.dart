import 'package:flutter/material.dart';

class ChatProvider extends ChangeNotifier {
  bool _isProgress = false;

  bool get isProgress => _isProgress;

  void setProgress(bool value) {
    _isProgress = value;
    notifyListeners();
  }
}
