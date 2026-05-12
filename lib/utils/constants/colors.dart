import 'package:flutter/material.dart';

// ─── LIGHT COLORS ─────────────────────────────────────────
const kRed = Color(0xFF911A19);
const kGold = Color(0xFFC5A35A);
const kCream = Color(0xFFF5F0EA);
const kPink = Color(0xFFE8D5DC);
const kWhite = Color(0xFFFFFFFF);
const kBlack = Color(0xFF000000);
const kText = Color(0xFF333333);

// ─── DARK COLORS ──────────────────────────────────────────
const kDarkRed = Color(0xFFB13C3B);
const kDarkGold = Color(0xFFD4B475);
const kDarkCream = Color(0xFF1C1416);
const kDarkPink = Color(0xFF1C0F12);
const kDarkBackground = Color(0xFF120809);
const kTextDark = Color(0xFFF5F0EA);

// ─── COMPATIBILITY ALIASES ───────────────────────────────
const kDark = kRed;
const kwhite = kWhite;
const kgolddark = kDarkGold;
const kCreamdark = kDarkCream;
const darkKPink = kDarkPink;
const ktext = kText;

class TColors {
  TColors._();

  static const Color primary = kRed;
  static const Color secondary = kGold;
  static const Color accent = kPink;

  static const Color textPrimary = kText;
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textWhite = kWhite;

  static const Color light = kCream;
  static const Color dark = kDarkBackground;

  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);
}
