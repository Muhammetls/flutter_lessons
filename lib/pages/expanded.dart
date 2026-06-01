import 'package:flutter/material.dart';

class ExpandedWidget extends StatelessWidget {
  const ExpandedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          children: [
            Expanded(flex: 1,
              child: Container(
                width: 50,
                height: 50,
                color: Colors.red,
              )
            ),
             Expanded(flex: 1,
              child: Container(
                width: 50,
                height: 50,
                color: Colors.blue,))
          ],
        ),
      ),
    );
  }
}