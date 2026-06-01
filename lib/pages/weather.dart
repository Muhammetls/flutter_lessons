import 'package:flutter/material.dart';
import 'package:flutter_lessons/models/weather_model.dart';
import 'package:flutter_lessons/services/weather_service.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final _weatherService =
      WeatherService("7b44063a1cae09b56baad581e3529796");

  Weather? _weather;
  bool _isLoading = true;

  Future<void> _fetchWeather() async {
    try {
      String cityName = await _weatherService.getCurrentCity();

      final weather = await _weatherService.getWeather(cityName);

      setState(() {
        _weather = weather;
        _isLoading = false;
      });
    } catch (e) {
      print(e);
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _isLoading
            ? const CircularProgressIndicator() 
            : _weather == null
                ? const Text("Error loading weather")
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _weather!.cityName,
                        style: const TextStyle(fontSize: 24),
                      ),
                      Text(
                        '${_weather!.temperature.round()}°C',
                        style: const TextStyle(fontSize: 32),
                      ),
                      Text(
                        _weather!.mainCondition,
                        style: const TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
      ),
    );
  }
}