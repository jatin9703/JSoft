

import 'package:flutter/foundation.dart';

class NavProvider extends ChangeNotifier {
  // section index, item index within that section
  int _sectionIndex = 1; // Tools
  int _itemIndex = 3;    // Invoices

  int get sectionIndex => _sectionIndex;
  int get itemIndex => _itemIndex;

  void select(int section, int item) {
    _sectionIndex = section;
    _itemIndex = item;
    notifyListeners();
  }

  bool isActive(int section, int item) =>
      _sectionIndex == section && _itemIndex == item;
}