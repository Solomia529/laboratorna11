import 'package:flutter/material.dart';

class ColorProvider extends ChangeNotifier {
  int _red;
  int _green;
  int _blue;

  ColorProvider({int red = 50, int green = 54, int blue = 230})
      : _red = red,
        _green = green,
        _blue = blue;

  int get red => _red;
  int get green => _green;
  int get blue => _blue;

  Color get color => Color.fromARGB(255, _red, _green, _blue);

  void setRed(int value) {
    if (value == _red) return;
    _red = value;
    notifyListeners();
  }

  void setGreen(int value) {
    if (value == _green) return;
    _green = value;
    notifyListeners();
  }

  void setBlue(int value) {
    if (value == _blue) return;
    _blue = value;
    notifyListeners();
  }

  void setRGB({int? red, int? green, int? blue}) {
    bool changed = false;
    if (red != null && red != _red) { _red = red; changed = true; }
    if (green != null && green != _green) { _green = green; changed = true; }
    if (blue != null && blue != _blue) { _blue = blue; changed = true; }
    if (changed) notifyListeners();
  }
}
