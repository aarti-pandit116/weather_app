part of 'weather_bloc.dart';

sealed class WeatherState {}

final class WeatherInitial extends WeatherState {}

class WeatherSuccess extends WeatherState {
  final Weather weather;
  final List<HourlyForecastModel> hourly;

  WeatherSuccess({required this.weather, required this.hourly});
}

final class WeatherFailure extends WeatherState {
  final String error;
  WeatherFailure(this.error);
}

final class WeatherLoading extends WeatherState {}
