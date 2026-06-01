import 'package:flutter/material.dart';

class ListState extends StatefulWidget {
  const ListState({super.key});

  @override
  State<ListState> createState() => _ListStateState();
}

class _ListStateState extends State<ListState> {
  final TextEditingController _controller = TextEditingController();
  List<String> fruits = ['apples', 'bananas', 'grapefruits'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: Text('flutter demo app'), centerTitle: true,),
      body: ListView.builder(
        itemCount: fruits.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(fruits[index], style: TextStyle(color: Colors.green),),
              trailing: IconButton(
                onPressed: () {
                  setState(() {
                    fruits.removeAt(index);
                  });
                },
                icon: Icon(Icons.delete),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text('add fruit'),
                content: TextField(
                  controller: _controller,
                  decoration: InputDecoration(hintText: 'enter a fruit name'),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: Text('cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        fruits.add(_controller.text);
                        _controller.clear();
                      });
                      Navigator.of(context).pop();
                    },
                    child: Text('add'),
                  ),
                ],
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
