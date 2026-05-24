import 'package:flutter/material.dart';

class AppColors {
  // Neutral / Background
  static const Color background = Color(0xFFFDE4ED); // Top pink
  static const Color bottomBackground = Color(0xFFF7ECED); // Lighter bottom pink
  static const Color surfaceWhite = Colors.white;
  static const Color cardGray = Color(0xFFF9F9F9); // Very light grey for some cards
  
  // Text
  static const Color textPrimary = Color(0xFF1D1B20); // Almost black
  static const Color textSecondary = Color(0xFF79747E); // Gray
  static const Color textLight = Color(0xFF8E8E93);
  
  // Accents matching the Flo design
  static const Color primaryPink = Color(0xFFF54273); // Main pink for the bubble / checks
  static const Color secondaryPink = Color(0xFFFF648D); // Lighter pink
  static const Color iconPink = Color(0xFFFF5280); 
  
  // Bottom Nav
  static const Color tealAccent = Color(0xFF1AA9B3); // Teal for active tab
  static const Color navItemUnselected = Color(0xFF757575);
  
  // Status Colors
  static const Color warningOrange = Color(0xFFE9961A);
  static const Color successGreen = Color(0xFF00A36C);
  
  // Aliases for missing colors
  static const Color primaryMaroon = Color(0xFF8B1D3B);
  static const Color buttonColor = Color(0xFFFDE4ED);
  static const Color accentFlo = primaryPink;
  static const Color fertileWindow = Color(0xFFE4F0EE);
  static const Color fertileWindowText = tealAccent;
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFDDE5), Color(0xFFF9F1F0), Colors.white],
    stops: [0.0, 0.4, 0.6],
  );
}
