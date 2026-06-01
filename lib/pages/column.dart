import 'package:flutter/material.dart';

class ColumnWidget extends StatelessWidget {
  const ColumnWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: const<Widget>[
        Text('widget 1'),
        Text('widget 2'),
        Text('widget 3'),
        Text('widget 4'),
        Text('flutter widget'),

      ],
    );
  }
}