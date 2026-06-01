import 'package:flutter/material.dart';
import 'package:flutter_lessons/pages/dropdownbutton.dart';
import 'package:flutter_lessons/pages/intro_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> todoList = [];

  @override
  void initState() {
    super.initState();
    todoList.addAll(['buy milk', 'wash dishes', ' buy milk']);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        title: Text('to do list'),
        centerTitle: true,
        backgroundColor: Colors.pink,
      ),
      body:Center(
        child: Column(
          children: [
            DropDownButton()
          ],
        ),
      ),  floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.greenAccent,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => IntroPage()),
          );
        },
        child: Icon(Icons.add_box, color: Colors.white),
      ),
    );
  }
}
