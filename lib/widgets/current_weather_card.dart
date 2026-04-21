import 'package:flutter/material.dart';
import 'package:weather_app/model/weather.dart';

class CurrentWeatherCard extends StatelessWidget {
  final Weather weather;
  const CurrentWeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          weather.cityName,
          style: TextStyle(color: Colors.white, fontSize: 26),
        ),
        SizedBox(height: 10),
        //humidity
        Text(
          "Humidity: ${weather.currentHumidity}%",
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
        //wind speed
        Text(
          "Wind Speed: ${weather.currentWindSpeed}",
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
        //pressure
        Text(
          "Pressure: ${weather.currentPressure}",
          style: TextStyle(color: Colors.white, fontSize: 14),
        ),
        Text(
          "${weather.currentTemp}°C",
          style: TextStyle(
            color: Colors.white,
            fontSize: 64,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          weather.currentSky,
          style: TextStyle(color: Colors.white70, fontSize: 18),
        ),
      ],
    );
  }
}
