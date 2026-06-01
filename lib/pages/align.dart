import 'package:flutter/material.dart';

class AlignWidget extends StatelessWidget {
  const AlignWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: Container(
        padding: const EdgeInsets.all(24),
        child: ListView.builder(
          itemCount: 5,
          itemBuilder: (context, index) {
            return Align(
              // widthFactor: 0.4,
              child: Container(
                width: 60,
                height: 60,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:Colors.lime,
                  border: Border.all(color: Colors.lime,width: 2),
                  image: DecorationImage(
                  image: AssetImage('assets/images/avatars/avatar${index + 1}.jpg'),
                  fit: BoxFit.cover,
),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
