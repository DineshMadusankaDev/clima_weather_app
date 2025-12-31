import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'services/weather.dart';
import 'about_screen.dart';
import 'city_screen.dart';

class LocationScreen extends StatefulWidget {
  final dynamic locationWeather;

  const LocationScreen({super.key, this.locationWeather});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  late int temperature;
  late String cityName;
  late String weatherIcon; // Corrected spelling: waetherIcon -> weatherIcon
  late String weatherMessage;
  WeatherModel weather = WeatherModel();

  @override
  void initState() {
    super.initState();
    updateUI(widget.locationWeather);
  }

  // Method to update UI elements based on weather data
  void updateUI(dynamic weatherData) {
    setState(() {
      if (weatherData == null) {
        temperature = 0;
        cityName = '';
        weatherMessage = 'Error fetching data..';
        weatherIcon = 'assets/cloud.json';
        weatherMessage = 'Unable to get weather data ☹️';
        return;
      }
      double temp = weatherData['main']['temp'];
      temperature = temp.toInt();

      cityName = weatherData['name'];
      var condition = weatherData['weather'][0]['id'];
      weatherIcon = weather.getWeatherIcon(condition);
      weatherMessage = weather.getMessage(temperature);

      cityName = weatherData['name'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // 1. Background Decoration: Linear Gradient
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blue.shade900,
              Colors.blue.shade400,
            ], // Dark blue to Light blue gradient
          ),
        ),
        constraints: BoxConstraints.expand(),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              // 2. Top Navigation Bar (Action Buttons)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    // GPS Location Button
                    IconButton(
                      onPressed: () async {
                        var weatherData = await weather.getLocationWeather();
                        updateUI(weatherData);
                      },
                      icon: Icon(
                        Icons.near_me,
                        size: 50.0,
                        color: Colors.white,
                      ),
                    ),

                    // Developer Profile Button
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AboutScreen(),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.person_pin,
                        size: 35.0,
                        color: Colors.white,
                      ),
                    ),

                    // City Search Button
                    IconButton(
                      onPressed: () async {
                        var typedName = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CityScreen()),
                        );
                        if (typedName != null) {
                          var weatherData = await weather.getCityWeather(
                            typedName,
                          );
                          updateUI(weatherData);
                        }
                      },
                      icon: Icon(
                        Icons.location_city,
                        size: 35.0,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              // 3. Main Weather Display (Centered)
              Column(
                children: [
                  // Weather Icon (Lottie Animation)
                  Lottie.asset(weatherIcon, height: 180, animate: true),
                  SizedBox(height: 10),

                  // Temperature Display
                  Text(
                    '$temperature°',
                    style: TextStyle(
                      fontFamily: 'Spartan MB',
                      fontSize: 90.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  // City Name
                  Text(
                    cityName,
                    style: TextStyle(
                      fontSize: 30.0,
                      color: Colors.white70,
                      letterSpacing: 2.0,
                    ),
                  ),
                ],
              ),

              // 4. Weather Advice / Message at the bottom
              Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  weatherMessage,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Spartan MB',
                    fontSize: 22.0, // Adjusted font size for better UI
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
