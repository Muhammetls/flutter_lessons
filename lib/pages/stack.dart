import 'package:flutter/material.dart';

class lesson extends StatelessWidget {
  const lesson({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  body: Stack(
    //textDirection: TextDirection.ltr,
    //alignment: Alignment.topCenter,
    //fit: StackFit.passthrough,
    children: [
      Card(
         clipBehavior: Clip.hardEdge,
        child: Container(
          width: 200,
          height: 300,
          decoration: BoxDecoration(
            gradient: RadialGradient(center: Alignment.bottomLeft,radius:0.9,colors: [
              Colors.blueAccent,
              Colors.lightBlueAccent,
            ] )
          ),
        ),
      ),
       Card(
        clipBehavior: Clip.hardEdge,
        child: Container(
          width: 150,
          height: 250,
          decoration: BoxDecoration(
            gradient: RadialGradient(center: Alignment.bottomLeft,radius:0.9,colors: [
              Colors.green.shade500,
              Colors.green.shade100,
            ] )
          ),
        ),
      ),
       Card(
        clipBehavior: Clip.hardEdge,
        child: Container(
          width: 100,
          height: 200,
          decoration: BoxDecoration(
            gradient: RadialGradient(center: Alignment.bottomLeft,radius:0.9,colors: [
              Colors.red,
              Colors.red.shade100,
            ] )
          ),
        ),
      )
    ],
  ),    
    );
  }
} 