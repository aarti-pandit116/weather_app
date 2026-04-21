class HourlyForecastModel {
  final DateTime time;
  final double temp;
  final String sky;

  HourlyForecastModel({required this.time, required this.temp, required this.sky});

  factory HourlyForecastModel.fromJson(Map<String, dynamic> json) {
    return HourlyForecastModel(
      time: DateTime.parse(json['dt_txt']),
      temp: (json['main']['temp'] as num).toDouble(),
      sky: json['weather'][0]['main'],
    );
  }
}
