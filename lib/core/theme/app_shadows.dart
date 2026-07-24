import 'package:flutter/material.dart';

/// Shadow presets for the soft, low-elevation card style used
/// throughout the design.
abstract class AppShadows {
  AppShadows._();

  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x0F14161F),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> modal = [
    BoxShadow(
      color: Color(0x2914161F),
      blurRadius: 24,
      offset: Offset(0, -4),
    ),
  ];
}
