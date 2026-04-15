import 'package:flutter/material.dart';

class AppShadows {
  AppShadows._();

  // Soft shadow for cards (subtle)
  static const List<BoxShadow> soft = [
    BoxShadow(
      color: Color(0x08000000),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  // Medium shadow for elevated content
  static const List<BoxShadow> medium = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
    BoxShadow(
      color: Color(0x06000000),
      blurRadius: 4,
      offset: Offset(0, 2),
    ),
  ];

  // Strong shadow for lifted/floating elements
  static const List<BoxShadow> lifted = [
    BoxShadow(
      color: Color(0x12000000),
      blurRadius: 24,
      offset: Offset(0, 12),
    ),
    BoxShadow(
      color: Color(0x08000000),
      blurRadius: 8,
      offset: Offset(0, 4),
    ),
  ];

  // Red/Primary accent shadow (for primary buttons)
  static const List<BoxShadow> primaryShadow = [
    BoxShadow(
      color: Color(0x20E53935),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];
}
