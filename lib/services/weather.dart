import 'package:http/http.dart' as http;
import 'package:geolocator/geolocator.dart';
import 'dart:convert';
import 'api_key.dart';

class WeatherModel {
  /// Returns the corresponding Lottie animation path based on the weather condition code.
  /// Condition codes are provided by OpenWeatherMap API.
  String getWeatherIcon(int condition) {
    if (condition < 300) {
      return 'assets/thunder.json';
    } else if (condition < 400) {
      return 'assets/rain.json';
    } else if (condition < 600) {
      return 'assets/rain.json';
    } else if (condition < 700) {
      return 'assets/snow.json';
    } else if (condition < 800) {
      return 'assets/mist.json';
    } else if (condition == 800) {
      return 'assets/sunny.json';
    } else if (condition <= 804) {
      return 'assets/cloud.json';
    } else {
      return 'assets/sunny.json';
    }
  }

  /// Returns a weather advice message based on the temperature.
  String getMessage(int temp) {
    if (temp > 25) {
      return 'It\'s 🍦 time';
    } else if (temp > 20) {
      return 'Time for shorts and 👕';
    } else if (temp < 10) {
      return 'You\'ll need 🧣 and 🧤';
    } else {
      return 'Bring a 🧥 just in case';
    }
  }

  /// Fetches weather data for a specific city name.
  Future<dynamic> getCityWeather(String cityName) async {
    try {
      Uri url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric',
      );
      http.Response response = await http.get(url);

      if (response.statusCode == 200) {
        String data = response.body;
        return jsonDecode(data);
      } else {
        print('Failed to load city weather: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Network Error: $e');
      return null;
    }
  }

  /// Fetches weather data based on the user's current GPS location.
  Future<dynamic> getLocationWeather() async {
    try {
      // Check and request location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      // Get current position with low accuracy for faster result
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(accuracy: LocationAccuracy.low),
      );

      // Call API using latitude and longitude
      Uri url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?lat=${position.latitude}&lon=${position.longitude}&appid=$apiKey&units=metric',
      );

      http.Response response = await http.get(url);

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        print('Failed to load location weather: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Location/Network Error: $e');
      return null;
    }
  }
}
