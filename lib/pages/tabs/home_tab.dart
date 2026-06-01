import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    
    final images = [
      ['assets/images/a.jpg', 'assets/images/b.jpg'],
      ['assets/images/e.jpg', 'assets/images/image.jpg'],
      ['assets/images/mmm.jpg', 'assets/images/mountain.jpg'],
      ['assets/images/a.jpg', 'assets/images/b.jpg'],
      ['assets/images/e.jpg', 'assets/images/image.jpg'],
      ['assets/images/mmm.jpg', 'assets/images/mountain.jpg'],
      ['assets/images/a.jpg', 'assets/images/b.jpg'],
      ['assets/images/e.jpg', 'assets/images/image.jpg'],
      ['assets/images/mmm.jpg', 'assets/images/mountain.jpg'],
      ['assets/images/a.jpg', 'assets/images/b.jpg'],
      ['assets/images/e.jpg', 'assets/images/image.jpg'],
      ['assets/images/mmm.jpg', 'assets/images/mountain.jpg'],
    ];

    return SingleChildScrollView(
      // ✅ контент теперь прокручивается
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: images.map((pair) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    pair[0],
                    height: 100,
                    width: 180,
                    fit: BoxFit.cover,
                  ),
                  Image.asset(
                    pair[1],
                    height: 100,
                    width: 180,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
