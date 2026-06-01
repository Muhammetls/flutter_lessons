import 'package:flutter/material.dart';

class IntrinsicwidthWidget extends StatelessWidget {
  const IntrinsicwidthWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IntrinsicWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 200,
              width: 100,
              color: Colors.red,
            ),
            
            Container(
              height: 150,
              width: 20,
              color: Colors.blue,
            ),
            
            Container(
              height: 120,
              width: 120,
              color: Colors.green,
            ),
            
            Container(
              height: 250,
              width: 50,
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}