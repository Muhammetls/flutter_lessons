import 'package:flutter/material.dart';

class SizedoverflowboxWidget extends StatelessWidget {
  const SizedoverflowboxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        color: Colors.purple,
        child: SizedOverflowBox(size: const Size(90, 90),
        child: ElevatedButton(onPressed: (){}, child: const
        Text('press me')
        ),
        ),
      ),
    );
  }
}