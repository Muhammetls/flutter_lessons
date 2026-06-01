// import 'package:flutter/material.dart';
// import 'package:flutter_lessons/clima/screens/location_screen.dart';
// import 'package:flutter_lessons/clima/services/location.dart';
// import 'package:flutter_lessons/clima/services/networking.dart';

// const apikey = '7b44063a1cae09b56baad581e3529796';
// const weatherUrl = 'https://api.openweathermap.org/data/2.5/weather';

// class LoadingScreen extends StatefulWidget {
//   const LoadingScreen(this.locationWeather);
//   final locationWeather;

//   @override
//   State<LoadingScreen> createState() => _LoadingScreenState();
// }

// class _LoadingScreenState extends State<LoadingScreen> {
//   late double longitude;
//   late double latitude;

//   double? temperature;
//   String? weatherDescription;
//   int? condition;
//   String? cityName;

//   @override
//   void initState() {
//     super.initState();
//     getLocationData();
//   }

//   void getLocationData() async {
//     Location location = Location();
//     await location.getCurentLocation();
//     latitude = location.latitude;
//     longitude = location.longtitude;
//     await getData(latitude, longitude);
//   }

//   Future<void> getData(double lat, double lon) async {
//     NetworkHelper networkHelper = NetworkHelper(
//       '$weatherUrl?lat=$lat&lon=$lon&appid=$apikey&units=metric',
//     );

//     var weatherData = await networkHelper.getData();
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) {
//           return LocationScreen(locationWeather: weatherData);
//         },
//       ),
//     );

//     // if (decodedData != null) {
//     //   setState(() {

//     //     longitude = decodedData['coord']['lon'];
//     //     weatherDescription = decodedData['weather'][0]['description'];
//     //     temperature = decodedData['main']['temp'].toDouble();
//     //     condition = decodedData['weather'][0]['id'];
//     //     cityName = decodedData['name'];
//     //   });
//     // }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: SpinKitDoubleBounce(color: Colors.white, size: 100.0),
//       ),
//     );
//   }
// }
