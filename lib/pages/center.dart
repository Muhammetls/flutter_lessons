import 'package:flutter/material.dart';

class CenterWidget extends StatelessWidget {
  const CenterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        color: Colors.lime,
        child: Center(
          child: Container(
            height: 100,
            width: 100,
            color: Colors.cyan,
          ),
        ),
      ),
    );
  }
}