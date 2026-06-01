import 'package:flutter/material.dart';

class ConstrainedboxWidget extends StatelessWidget {
  const ConstrainedboxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints:BoxConstraints(
        maxHeight: 400,
        maxWidth: 300,
        minHeight: 200,
        minWidth: 100,
      ) ,
      child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20),

      child : ClipRRect(
        borderRadius: BorderRadius.circular(16),
      child : Image.network('https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d'),
    )));
  }
}