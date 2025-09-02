import 'package:flutter/material.dart';

class AppStyles {
  static const double cardRadius = 16.0;
  static const double imageRadius = 12.0;
  static const double cardPadding = 16.0;
  static const double spacing = 16.0;
  
  static const Color primaryGreen = Color(0xFF0EBE7F);
  static const Color favoriteRed = Color(0xFFEF4444);
  static const Color textPrimary = Color(0xFF1E1E1E);
  static const Color textSecondary = Color(0xFF677294);
  static const Color textTertiary = Color(0xFF9CA3AF);
  static const Color starColor = Color(0xFFFFC107);
  static const Color backgroundColor = Color(0xFFF8F9FA);
  
  static const TextStyle nameStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );
  
  static const TextStyle descr = TextStyle(
    fontSize: 14,
    color: primaryGreen,
    fontWeight: FontWeight.w400,
  );
  
  static const TextStyle exper = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w200,
    color: textSecondary,
  );
  
  static const TextStyle reviewStyle = TextStyle(
    fontSize: 12,
    color: textTertiary,
    fontWeight: FontWeight.w400,
  );
  
  static const TextStyle availableStyle = TextStyle(
    fontSize: 12,
    color: textSecondary,
    fontWeight: FontWeight.w400,
  );
  
  static const TextStyle timeStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: primaryGreen,
  );
  
  static const TextStyle buttonStyle = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
  );
}
