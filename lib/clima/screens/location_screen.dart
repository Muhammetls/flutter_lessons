import 'package:flutter/material.dart';
import 'package:flutter_lessons/clima/utilities/constants.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/location_background.jpg"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.8),
              BlendMode.dstATop,
            ),
          ),
        ),
        constraints: BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: <Widget>[
                  GestureDetector(onTap: () {}, child: Icon(Icons.near_me)),
                  GestureDetector(
                    onTap: () {},
                    child: Icon(Icons.location_city),
                  ),
                ],
              ),
              Padding(padding: EdgeInsets.only(left: 15.0),
              child: Row(
                children: <Widget>[
                  Text("32^",style: kTempTextStyle,),
                  Text("☀️",style: kConditionTextStyle,)
                ],
              ),
              ),
              Padding(padding: EdgeInsets.only(right: 15.0),
              child: Text("It's 🍦 time in San Francisco!",style: kMessageTextStyle,textAlign: TextAlign.right,),
              )
            ],
          ),
        ),
      ),
    );
  }
}
