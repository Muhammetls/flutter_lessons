import 'package:flutter/material.dart';

class InkwelWidget extends StatelessWidget {
  const InkwelWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('flutter demo')),
      body: Material(
        color: Colors.red,

        child: InkWell(
          splashColor: Colors.blue,

          onTap: () {
            print('ontap');
          },
          onLongPress: () {
            print('onlong press');
          },
          child: SizedBox(
            height: 500,
            width: 500,

            child: Center(
              child: Text('click me', style: TextStyle(fontSize: 30)),
            ),
          ),
        ),
      ),
    );
  }
}
