import 'package:flutter/foundation.dart';

class LightProvider with ChangeNotifier {
  bool _isOn = false;

  bool get isOn => _isOn;

  void toggle() {
    _isOn = !_isOn;
    notifyListeners(); // tell UI to update
  }
}