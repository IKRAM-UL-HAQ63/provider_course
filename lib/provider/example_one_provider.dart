import 'package:flutter/foundation.dart';

class ExampleOneProvider with ChangeNotifier{
  double _value = 1.0;
  double get value1 => _value;

  void changeValue(double newValue){
    _value = newValue;
    notifyListeners();
  }
}