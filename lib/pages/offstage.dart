import 'package:flutter/material.dart';

class OffstageWidget extends StatefulWidget {
  const OffstageWidget({super.key});

  @override
  State<OffstageWidget> createState() => _OffstageWidgetState();
}

class _OffstageWidgetState extends State<OffstageWidget> {
  bool isHidden = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Offstage(
              offstage: isHidden,
              child: Container(
                height: 100,
                width: 100,
                color: Colors.blue,
                child: Icon(Icons.flutter_dash,size:70,color: Colors.black,),
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: 
            (){
setState(() {
  isHidden = !isHidden;
});
            }, child: Text(isHidden?'show':'hide'))
          ],
        ),
    ));
  }
}
