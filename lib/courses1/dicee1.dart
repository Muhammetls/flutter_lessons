import 'package:flutter/material.dart';
import 'dart:math';

class Dicee1 extends StatefulWidget {
  const Dicee1({super.key});

  @override
  State<Dicee1> createState() => _Dicee1State();
}

class _Dicee1State extends State<Dicee1> {
  var leftdicechanger = 1;
  var rightdicechanger = 1;
  @override
  Widget build(BuildContext context) {
    void diceFaceChanger() {
      setState(() {
        leftdicechanger = Random().nextInt(6) + 1;
        rightdicechanger = Random().nextInt(6) + 1;
      });
    }

    return Center(
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: TextButton(
                onPressed: () {
                  diceFaceChanger();
                },
                child: Image.asset('assets/dice/dice$leftdicechanger.png'),
              ),
            ),
          ),
            Expanded(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: TextButton(
                onPressed: () {
                  diceFaceChanger();
                },
                child: Image.asset('assets/dice/dice$rightdicechanger.png'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
