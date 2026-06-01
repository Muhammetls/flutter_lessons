import 'package:flutter/material.dart';

class FractionallySizedBoxWidget extends StatelessWidget {
  const FractionallySizedBoxWidget({super.key, required double heightFactor, required double widthFactor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      Center(
        child: Container(
          
          height: 200,
          width: 300,
          color: Colors.deepPurpleAccent,
          child: FractionallySizedBox(
          
          widthFactor: 0.6,
          heightFactor: 0.4,
          child: ElevatedButton(
            child: const Text('press'),
            onPressed: (){},
          ),
        ),
        ),
      ),
    );
  }
}