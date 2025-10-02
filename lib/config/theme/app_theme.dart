import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final seedColor = Color(0xFF1E1C36);

class AppTheme {
  final bool isDark;

  AppTheme({required this.isDark});

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: seedColor,
    brightness: isDark ? Brightness.dark : Brightness.light,
    listTileTheme: ListTileThemeData(
      iconColor: seedColor
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFF1E1C36),
      surfaceTintColor: Colors.transparent
    )
  );

  static setSystemUIOverlayStyle({required bool isDark}) {
    final themeBrightness = isDark ? Brightness.dark : Brightness.light;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarBrightness: themeBrightness,
        statusBarIconBrightness: themeBrightness,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: themeBrightness,
        statusBarColor: Colors.transparent
      )
    );
  }
}
