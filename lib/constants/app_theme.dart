import 'package:flutter/material.dart';
import 'style.dart';

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      brightness: Brightness.light,
      useMaterial3: true,
      colorScheme:
          ColorScheme.fromSeed(
            seedColor: KStyle.cPinkOrgColor,
            brightness: Brightness.light,
          ).copyWith(
            primary: KStyle.cPinkOrgColor,
            secondary: KStyle.cSecondaryColor,
          ),
      scaffoldBackgroundColor: KStyle.cLightBackgroundColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      colorScheme:
          ColorScheme.fromSeed(
            seedColor: KStyle.cPinkOrgColor,
            brightness: Brightness.dark,
          ).copyWith(
            primary: KStyle.cPinkOrgColor,
            secondary: KStyle.cSecondaryColor,
          ),
      scaffoldBackgroundColor: KStyle.c26BlackColor,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
    );
  }
}