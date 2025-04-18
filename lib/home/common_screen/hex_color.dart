import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';

class HexColor extends Color {
  static int _getColorFromHex(String hexColor) {
    try {
      // print('_getColorFromHex ${hexColor}');
      hexColor = hexColor.toUpperCase().replaceAll("#", "");
      if (hexColor.length == 6) {
        hexColor = "FF" + hexColor;
      }
      return int.parse(hexColor, radix: 16);
    } catch (e) {
      List<Color> colors = [
        Colors.redAccent,
        Colors.teal,
        Colors.green,
        Colors.grey
      ];
      Random random = Random();
      int cindex = random.nextInt(colors.length);
      Color tempcol = colors[cindex];
      return tempcol.value;
    }
  }

  HexColor(final String hexColor) : super(_getColorFromHex(hexColor));
}