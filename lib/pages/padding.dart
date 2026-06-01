import 'package:flutter/material.dart';

class PaddingWidget extends StatelessWidget {
  const PaddingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height:200,
            color: Colors.red,
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20,horizontal: 50),
            child: Container(
              height: 200,
              width: 500,
              color: Colors.green,
            ),
          ),
          Container(
          height: 200,
          color: Colors.blue,
          )
        ],
      ),
    );
  }
}