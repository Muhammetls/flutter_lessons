import 'package:flutter/material.dart';
import 'dart:math';

class BallWidget extends StatefulWidget {
  const BallWidget({super.key});

  @override
  State<BallWidget> createState() => _BallWidgetState();
}

class _BallWidgetState extends State<BallWidget> {
    var ballnumber = 1;
  @override
  Widget build(BuildContext context) {

    void ballFaceChanger() {
      setState(() {
        ballnumber = Random().nextInt(5)+1 ;
      });
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('ASK ME SOMETHING',style: TextStyle(color: Colors.orange),),
        
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Expanded(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: TextButton(
              onPressed: () {
                ballFaceChanger();
              },
              child: Image.asset('assets/balls/ball$ballnumber.png'),
            ),
          ),
        ),
      ),
    );
  }
}
