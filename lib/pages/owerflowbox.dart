import 'package:flutter/material.dart';

class OverflowBoxWidget extends StatelessWidget {
  const OverflowBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        color: Colors.red,
        child: OverflowBox(
          maxHeight: 200,
          maxWidth: 200,
          child: Container(
            color: Colors.red.withOpacity(0.5),
            width: double.infinity,
            height: double.infinity,
          ),
        ),
      ),
    );
  }
}