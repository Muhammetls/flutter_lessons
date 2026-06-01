import 'package:geolocator/geolocator.dart';

class Location {
  late double longtitude;
   late double latitude;
  Future<void> getCurentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
      );
      latitude = position.latitude;
      longtitude = position.longitude;

    } catch (e) {
      print(e);
    }
  }

  
}
