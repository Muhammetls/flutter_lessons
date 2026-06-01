import 'package:flutter/material.dart';

class FittedboxWidget extends StatelessWidget {
  const FittedboxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body:Center(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        height: 70,
        width: 400,
        color: Colors.black,
        child: FittedBox(
          child: Text(
            'there is used fittedbox widget ',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    ));
  }
}