import 'package:flutter/material.dart';

class IampoorWidget extends StatelessWidget {
  const IampoorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text('Iam Poor'),centerTitle: true,
      ),
      body: Center(
        child: Image.asset('assets/images/a.jpg'),
      ),
    );
  }
}