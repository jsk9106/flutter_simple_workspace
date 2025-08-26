import 'package:flutter/material.dart';

extension BuildContextExtensions on BuildContext {
  bool get isBrightness {
    Brightness brightnessValue = Theme.of(this).brightness;

    return brightnessValue == Brightness.light;
  }
}
