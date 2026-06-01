import 'package:flutter/material.dart';

final darkTheme = ThemeData(
  primarySwatch: Colors.yellow,
  scaffoldBackgroundColor: const Color.fromARGB(255, 159, 159, 159),
  dividerColor: Colors.white,
  listTileTheme: ListTileThemeData(iconColor: Colors.white),
  appBarTheme: AppBarTheme(
    backgroundColor: const Color.fromARGB(255, 159, 159, 159),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.w700,
    ),
  ),

  textTheme: TextTheme(
    bodyMedium: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.w500,
    ),
    labelSmall: TextStyle(
      color: Colors.white.withOpacity(0.6),
      fontSize: 14,
      fontWeight: FontWeight.w700,
    ),
  ),
);
