import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'location_screen.dart';
import '../services/api_key.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    // Trigger location fetching as soon as the screen loads
    getLocation();
  }

  // Method to get current GPS location and request permissions
  void getLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // Configure location settings for better performance
    LocationSettings locationSettings = const LocationSettings(
      accuracy: LocationAccuracy.low,
      distanceFilter: 100,
    );

    try {
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: locationSettings,
      );
      // Once location is obtained, fetch weather data
      getData(position.latitude, position.longitude);
    } catch (e) {
      print("Error getting location: $e");
      // Handle location errors here (e.g., show an alert)
    }
  }

  // Method to fetch weather data from OpenWeatherMap API
  void getData(double lat, double lon) async {
    Uri url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$apiKey&units=metric',
    );

    try {
      http.Response response = await http.get(url);

      if (response.statusCode == 200) {
        String data = response.body;
        var decodedData = jsonDecode(data);

        // 🛡️ Safety Check: Check if the widget is still in the widget tree
        if (!mounted) return;

        // Navigate to LocationScreen with the fetched data
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) {
              return LocationScreen(locationWeather: decodedData);
            },
          ),
        );
      } else {
        print('API Error: ${response.statusCode}');
      }
    } catch (e) {
      print('Network Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // Improved UI: Use a CircularProgressIndicator instead of just text
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.blue),
            SizedBox(height: 20),
            Text(
              'Fetching Weather...',
              style: TextStyle(fontSize: 18.0, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
