import 'package:flutter/material.dart';

class AppColors {
  // Prevent instantiation
  AppColors._();
  
  // Primary Colors - Food delivery theme
  static const Color primary = Color(0xFFFF6B35); // Vibrant orange
  static const Color primaryDark = Color(0xFFE85D2A);
  static const Color primaryLight = Color(0xFFFF8C61);
  
  // Secondary Colors
  static const Color secondary = Color(0xFF4ECDC4); // Teal accent
  static const Color secondaryDark = Color(0xFF3DB8AF);
  static const Color secondaryLight = Color(0xFF6FD9D1);
  
  // Semantic Colors
  static const Color success = Color(0xFF00B894);
  static const Color error = Color(0xFFFF7675);
  static const Color warning = Color(0xFFFDCB6E);
  static const Color info = Color(0xFF74B9FF);
  
  // Neutral Colors - Light Mode
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF2D3436);
  static const Color textSecondaryLight = Color(0xFF636E72);
  static const Color dividerLight = Color(0xFFDFE6E9);
  
  // Neutral Colors - Dark Mode
  static const Color backgroundDark = Color(0xFF1A1A1A);
  static const Color surfaceDark = Color(0xFF2D2D2D);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB2BEC3);
  static const Color dividerDark = Color(0xFF4A4A4A);
  
  // Status Colors
  static const Color statusPlaced = Color(0xFF74B9FF);
  static const Color statusAccepted = Color(0xFF55EFC4);
  static const Color statusPreparing = Color(0xFFFDCB6E);
  static const Color statusPicked = Color(0xFFA29BFE);
  static const Color statusOnTheWay = Color(0xFF6C5CE7);
  static const Color statusDelivered = Color(0xFF00B894);
  static const Color statusCancelled = Color(0xFFFF7675);
}
