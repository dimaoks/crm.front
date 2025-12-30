import 'package:flutter/material.dart';

class ExpandAllController extends ChangeNotifier {
  bool _isExpanded = false;
  bool _force = false;
  int _revision = 0;

  bool get isExpanded => _isExpanded;

  int get revision => _revision;

  void expandAll() {
    if (_force) {
      _force = false;
    } else if (_isExpanded) {
      return;
    }

    _isExpanded = true;
    _revision++;
    notifyListeners();
  }

  void collapseAll() {
    if (_force) {
      _force = false;
    } else if (!_isExpanded) {
      return;
    }

    _isExpanded = false;
    _revision++;
    notifyListeners();
  }

  void reset() {
    _force = true;
  }
}
