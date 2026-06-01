import 'package:flutter/material.dart';

class GridviewWidget extends StatelessWidget {
  const GridviewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder:(_,index)=>GridTile(
        header: const GridTileBar(
          backgroundColor: Colors.black,
          leading: Icon(Icons.person),
        title: Text('flutter mapp'),
        trailing: Icon(Icons.menu),
       
        ), child: Image.network(
          'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',
          fit: BoxFit.cover, 
      
    ),),itemCount: 10,);
  }
}
