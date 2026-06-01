import 'package:flutter/material.dart';

class IntrinsicheigtWidget extends StatelessWidget {
  const IntrinsicheigtWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IntrinsicHeight(
        child: Row(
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
              width: 100,
              color: Colors.blue,
            ),
            
            Container(
              height: 120,
              width: 100,
              color: Colors.green,
            ),
            
            Container(
              height: 250,
              width: 100,
              color: Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}