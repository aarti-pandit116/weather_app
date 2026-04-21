class Weather {
  final double currentTemp;
  final String currentSky;
  final String description;
  final int currentHumidity;
  final int currentPressure;
  final double currentWindSpeed;
  final String cityName;

  Weather({
    required this.currentTemp,
    required this.currentSky,
    required this.description,
    required this.currentHumidity,
    required this.currentPressure,
    required this.currentWindSpeed,
    required this.cityName,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      currentTemp: (json['main']['temp'] as num).toDouble(),
      currentSky: json['weather'][0]['main'],
      description: json['weather'][0]['description'],
      currentHumidity: json['main']['humidity'],
      currentPressure: json['main']['pressure'],
      currentWindSpeed: (json['wind']['speed'] as num).toDouble(),
      cityName: json['name'],
    );
  }
}
