import 'package:flutter/material.dart';
import 'package:hok/utils/constants/colors.dart';

class AppTheme {
  AppTheme._();

  // ─── LIGHT THEME ───────────────────────────────────────
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: kRed,
    scaffoldBackgroundColor: kCream,
    
    colorScheme: ColorScheme.light(
      primary: kRed,
      onPrimary: kWhite,
      secondary: kGold,
      onSecondary: kWhite,
      surface: kWhite,
      onSurface: kBlack,
      error: Colors.red,
      onError: kWhite,
      tertiary: kPink,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: kCream,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(color: kBlack),
      actionsIconTheme: IconThemeData(color: kBlack),
      titleTextStyle: TextStyle(
        color: kBlack,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      elevation: 0,
      centerTitle: true,
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: kBlack),
      headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: kBlack),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: kBlack),
      bodyLarge: TextStyle(fontSize: 16, color: kBlack),
      bodyMedium: TextStyle(fontSize: 14, color: kBlack),
      labelLarge: TextStyle(fontSize: 12, color: Colors.grey),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kRed,
        foregroundColor: kWhite,
        elevation: 0,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kWhite,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kGold, width: 1),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),

    iconTheme: const IconThemeData(color: kBlack),
    
    cardTheme: CardThemeData(
      color: kWhite,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: kWhite,
      selectedItemColor: kRed,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
    ),
  );

  // ─── DARK THEME ────────────────────────────────────────
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: kDarkRed,
    scaffoldBackgroundColor: kDarkBackground,

    colorScheme: ColorScheme.dark(
      primary: kDarkRed,
      onPrimary: kWhite,
      secondary: kDarkGold,
      onSecondary: kWhite,
      surface: kDarkCream,
      onSurface: kWhite,
      error: Colors.redAccent,
      onError: kWhite,
      tertiary: kDarkPink,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: kDarkBackground,
      surfaceTintColor: Colors.transparent,
      iconTheme: IconThemeData(color: kWhite),
      actionsIconTheme: IconThemeData(color: kWhite),
      titleTextStyle: TextStyle(
        color: kWhite,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      elevation: 0,
      centerTitle: true,
    ),

    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: kWhite),
      headlineMedium: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: kWhite),
      titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: kWhite),
      bodyLarge: TextStyle(fontSize: 16, color: kWhite),
      bodyMedium: TextStyle(fontSize: 14, color: kWhite),
      labelLarge: TextStyle(fontSize: 12, color: Colors.grey),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kDarkRed,
        foregroundColor: kWhite,
        elevation: 0,
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kDarkCream,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: kDarkGold, width: 1),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),

    iconTheme: const IconThemeData(color: kWhite),

    cardTheme: CardThemeData(
      color: kDarkCream,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: kDarkCream,
      selectedItemColor: kDarkGold,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
    ),
  );
}
