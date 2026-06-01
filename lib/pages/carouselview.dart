import 'package:flutter/material.dart';

class CarouselviewWidget extends StatelessWidget {
   CarouselviewWidget({super.key});
  final  List <String> images = [
      'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',
      'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',
      'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',
      'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: CarouselView(itemExtent: 300, children: List.generate(
        images.length, 
        (index)=>Image.network(images[index],fit: BoxFit.cover,)
        )),
    );
  }
}