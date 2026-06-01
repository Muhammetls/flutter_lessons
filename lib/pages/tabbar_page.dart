import 'package:flutter/material.dart';

import 'tabs/home_tab.dart';

class TabbarPage extends StatelessWidget {
  const TabbarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          toolbarHeight: 0,
          bottom: const TabBar(
            indicatorSize: TabBarIndicatorSize.tab,
            unselectedLabelColor: Colors.grey,
            dividerColor: Colors.black,
            indicatorColor: Color.fromARGB(195, 76, 175, 79),
            labelColor: Color.fromARGB(255, 214, 214, 214),
            tabAlignment: TabAlignment.start,
            padding: EdgeInsets.zero,
            isScrollable: true,
            labelStyle: TextStyle(fontSize: 16),
            tabs: [
              Tab(text: "Все"),
              Tab(text: "Главная"),
              Tab(text: "Музыка"),
              Tab(text: "Фильмы"),
              Tab(text: "Сериалы"),
              Tab(text: "Мультфильмы"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Container(color: Colors.black, child: HomeTab()),
            Container(color: Colors.red, child: const Icon(Icons.person)),
            Container(color: Colors.green, child: const Icon(Icons.settings)),
            Container(color: Colors.green, child: const Icon(Icons.settings)),
            Container(color: Colors.green, child: const Icon(Icons.settings)),
            Container(color: Colors.green, child: const Icon(Icons.settings)),
          ],
        ),
      ),
    );
  }
}
