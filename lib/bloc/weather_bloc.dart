import 'package:bloc/bloc.dart';
import 'package:weather_app/model/hourly_forecast.dart';
import 'package:weather_app/model/weather.dart';
import 'package:weather_app/repository/weather_repo.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final WeatherRepo weatherRepo;
  WeatherBloc(this.weatherRepo) : super(WeatherInitial()) {
    on<WeatherFetch>(_getCurrentWeather);
  }

  void _getCurrentWeather(
    WeatherFetch event,
    Emitter<WeatherState> emit,
  ) async {
    emit(WeatherLoading());
    try {
      final weather = await weatherRepo.getCurrentWeather(event.city);
      final hourly = await weatherRepo.getForecast(event.city);
      emit(WeatherSuccess(weather: weather, hourly: hourly));
    } catch (e) {
      emit(WeatherFailure(e.toString()));
    }
  }
}
