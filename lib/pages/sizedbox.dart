import 'package:flutter/material.dart';

class SizedboxWidget extends StatelessWidget {
  const SizedboxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
children: [
  SizedBox(
    height: 160,
    width: 160,
    child: Material(
      color: Colors.purple,
    ),
  ),
  SizedBox(height: 30,),
  ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 65),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14)
      ),
      shadowColor: Colors.white,
    ),
    onPressed: (){}, child: const Text('press',style: TextStyle(
fontSize: 22,color: Colors.black,
  ),))
],
    );
  }
}