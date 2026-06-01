import 'package:flutter/material.dart';

class ProviderWIdget extends StatefulWidget {
  const ProviderWIdget({super.key});

  @override
  State<ProviderWIdget> createState() => _ProviderWIdgetState();
}

class _ProviderWIdgetState extends State<ProviderWIdget> {
  final _currentIndex = 1;
  @override
  Widget build(BuildContext context) {
    final List<Widget> provider = [
      Center(child: Text('Home')),
      Center(child: Text('Settings')),
    ];
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('HOME')),
      body: provider[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          index = _currentIndex;
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings',),
        ],
      ),
    );
  }
}
