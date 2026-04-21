import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/bloc/weather_bloc.dart';
import 'package:weather_app/widgets/hourly_forecast_card.dart';
import '../widgets/current_weather_card.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  void initState() {
    super.initState();
    context.read<WeatherBloc>().add(WeatherFetch(city: "Ahmedabad"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WeatherBloc, WeatherState>(
        builder: (context, state) {
          if (state is WeatherLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is WeatherSuccess) {
            final data = state.weather;
            final hourlyData = state.hourly;
            return Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff4facfe), Color(0xff00f2fe)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    CurrentWeatherCard(weather: data),
                    SizedBox(height: 20),
                    HourlyForecastWidget(hourly: hourlyData),
                  ],
                ),
              ),
            );
          }

          if (state is WeatherFailure) {
            return Center(child: Text(state.error));
          }

          return const Center(child: Text("Something went wrong"));
        },
      ),
    );
  }
}
