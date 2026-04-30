import 'package:flutter/material.dart';

/// Gap untuk tinggi (vertical spacing)
class GapHeight {
  static const xs = SizedBox(height: 4);
  static const sm = SizedBox(height: 8);
  static const md = SizedBox(height: 16);
  static const lg = SizedBox(height: 24);
  static const xl = SizedBox(height: 32);
  static const xxl = SizedBox(height: 48);

  /// Custom height
  static SizedBox custom(double value) => SizedBox(height: value);
}

/// Gap untuk lebar (horizontal spacing)
class GapWidth {
  static const xs = SizedBox(width: 4);
  static const sm = SizedBox(width: 8);
  static const md = SizedBox(width: 16);
  static const lg = SizedBox(width: 24);
  static const xl = SizedBox(width: 32);
  static const xxl = SizedBox(width: 48);

  /// Custom width
  static SizedBox custom(double value) => SizedBox(width: value);
}
