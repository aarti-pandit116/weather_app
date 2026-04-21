import 'package:http/http.dart' as http;

class WeatherDataProvider {
  Future<String> getCurrentWeather(String city) async {
    try {
      final res = await http.get(
        Uri.parse(
          "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=4af409a4c67493e64a7c44c96d9c51e3&units=metric",
        ),
      );
      return res.body;
    } catch (e) {
      print("error is $e");
      throw e.toString();
    }
  }

  Future<String> getForecast(String city) async {
    try {
      final res = await http.get(
        Uri.parse(
          "https://api.openweathermap.org/data/2.5/forecast?q=$city&appid=4af409a4c67493e64a7c44c96d9c51e3&units=metric",
        ),
      );
      return res.body;
    } catch (e) {
      print("error is $e");
      throw e.toString();
    }
  }
}
