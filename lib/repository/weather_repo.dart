import 'dart:convert';
import 'package:weather_app/model/hourly_forecast.dart';
import 'package:weather_app/model/weather.dart';
import 'package:weather_app/provider/weather_data_provider.dart';

class WeatherRepo {
  final WeatherDataProvider weatherDataProvider;
  WeatherRepo(this.weatherDataProvider);

  Future<Weather> getCurrentWeather(String city) async {
    try {
      final weatherData = await weatherDataProvider.getCurrentWeather(city);
      final data = jsonDecode(weatherData);
      if (data['cod'] != 200) {
        throw Exception(data['message']);
      }
      return Weather.fromJson(data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<List<HourlyForecastModel>> getForecast(String city) async {
    try {
      final forecastData = await weatherDataProvider.getForecast(city);
      final data = jsonDecode(forecastData);
      // if (data['cod'] != 200) {
      //   throw Exception(data['message']);
      // }
      return (data['list'] as List<dynamic>)
          .map((e) => HourlyForecastModel.fromJson(e))
          .toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
