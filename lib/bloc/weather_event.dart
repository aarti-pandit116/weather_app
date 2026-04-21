part of 'weather_bloc.dart';

sealed class WeatherEvent {}

final class WeatherFetch extends WeatherEvent {
  final String city;
  WeatherFetch({required this.city});

  @override
  List<Object> get props => [city];
}
