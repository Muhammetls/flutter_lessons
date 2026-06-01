import 'package:flutter/material.dart';
import 'package:flutter_lessons/clima/utilities/constants.dart';
class CityScreen extends StatefulWidget {
  const CityScreen({super.key});

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/city_backgroud.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        constraints: BoxConstraints.expand(),
        child: SafeArea(child: Column(

          children: <Widget>[
            Align(alignment: Alignment.bottomLeft,
            child: GestureDetector(
              onTap: (){
              },
              child: Icon(Icons.arrow_back_ios,size: 50.0,),
            ),
            ),
            Container(
              padding: EdgeInsets.all(20.0),
              child: null,
            ),
            GestureDetector(
              onTap: (){},
              child: Text("Get Weather",style: kButtonTextStyle,),
            )
          ],
        )),
      ),
    );
  }
}
