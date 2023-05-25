import 'package:flutter/material.dart';

const Color bambooGreen = Color.fromRGBO(27, 167, 132, 100);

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
