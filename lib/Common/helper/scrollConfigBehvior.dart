   import 'dart:ui';

import 'package:flutter/material.dart';

customScrollConfigBeh(BuildContext context){
  return ScrollConfiguration.of(context).copyWith(dragDevices: {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.invertedStylus,
    PointerDeviceKind.stylus,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.unknown,
    PointerDeviceKind.values[0],
  },);
   }