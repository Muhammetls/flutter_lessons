import 'package:flutter/material.dart';
import 'package:flutter_lessons/routes/routes.dart';
import 'package:flutter_lessons/theme/theme.dart';

class CryptoCurrenciesList extends StatelessWidget {
  const CryptoCurrenciesList({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CryptoCurrenciesList',
      theme: darkTheme,
     routes: routes,
    );
  }
}