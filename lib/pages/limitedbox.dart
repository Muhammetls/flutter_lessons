import 'package:flutter/material.dart';

class LimitedboxWidget extends StatelessWidget {
  const LimitedboxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return LimitedBox(
            maxHeight: 100,
            child: Container(
              margin: const EdgeInsets.all(16),
              alignment: Alignment.center,
              height: 500,
              color: Colors.orange,
              child: Text('${index+1}'),
            ),
          );
        },
      ),
    );
  }
}
