import 'package:flutter/material.dart';
import 'package:weather_app/model/hourly_forecast.dart';

class HourlyForecastWidget extends StatelessWidget {
  const HourlyForecastWidget({super.key, required this.hourly});

  final List<HourlyForecastModel> hourly;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 8, // show first 8 (24 hours)
        itemBuilder: (context, index) {
          final item = hourly[index];

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// TIME
                Text(
                  TimeOfDay.fromDateTime(item.time).format(context),
                  style: const TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 8),

                /// ICON (basic for now)
                TweenAnimationBuilder(
                  tween: Tween(begin: 0.0, end: 10.0),
                  duration: const Duration(seconds: 2),
                  builder: (context, value, child) {
                    return Transform.translate(
                      offset: Offset(0, value),
                      child: child,
                    );
                  },
                  child: const Icon(Icons.wb_sunny, color: Colors.white),
                ),

                const SizedBox(height: 8),

                /// TEMP (FIXED 🔥)
                Text(
                  "${item.temp.toStringAsFixed(1)}°C",
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
