import 'package:flutter/material.dart';

class IndexedstackWidget extends StatefulWidget {
  const IndexedstackWidget({super.key});

  @override
  State<IndexedstackWidget> createState() => _IndexedstackWidgetState();
}

class _IndexedstackWidgetState extends State<IndexedstackWidget> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10.0),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              ElevatedButton(
                child: const Text('0'),
                onPressed: () {
                  setState(() {
                    index = 0;
                  });
                },
              ),
              ElevatedButton(
                child: const Text('1'),
                onPressed: () {
                  setState(() {
                    index = 1;
                  });
                },
              ),
              ElevatedButton(
                child: const Text('2'),
                onPressed: () {
                  setState(() {
                    index = 2;
                  });
                },
              ),
            ],
          ),
          IndexedStack(
            index: index,
            children: <Widget>[
              Center(
                child: Image.network('https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',),
              ),
              Center(
                child: Image.network('https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',),
              ),
              Center(
                child: Image.network('https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',),
              )
            ],
          )
        ],
      ),
    );
  }
}
