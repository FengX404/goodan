import 'package:flutter/material.dart';

const Color bambooGreen = Color.fromRGBO(27, 167, 132, 1);
const Color strawberryRed = Color.fromRGBO(239, 111, 72, 1);

final ThemeData lightTheme = ThemeData.light().copyWith(
  primaryColor: bambooGreen,
  appBarTheme: const AppBarTheme(
    backgroundColor: bambooGreen,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: bambooGreen,
  ),
);

final ThemeData darkTheme = ThemeData.dark();
