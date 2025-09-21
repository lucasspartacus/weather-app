//Currently weather card
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../utils/weather_utils.dart';

class WeatherCard extends StatelessWidget {
  final String city;
  final double temp;
  final double tempCelsius;
  final String unit;
  final bool isCelsius;
  final void Function(bool) onUnitToggle;
  final String mainWeather;
  final String description;
  final double minTemp;
  final double maxTemp;

  const WeatherCard({
    super.key,
    required this.city,
    required this.temp,
    required this.tempCelsius,
    required this.unit,
    required this.isCelsius,
    required this.onUnitToggle,
    required this.mainWeather,
    required this.description,
    required this.minTemp,
    required this.maxTemp,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),
      elevation: 12,
      shadowColor: Colors.black45,
      margin: EdgeInsets.zero,
      child: Container(
        decoration: BoxDecoration(
          gradient: getWeatherBackground(mainWeather),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(city, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("°C"),
                Switch(value: !isCelsius, onChanged: onUnitToggle),
                const Text("°F"),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                "${temp.toStringAsFixed(1)} $unit",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: getTempColor(tempCelsius),
                ),
              ),
            ),
            const SizedBox(height: 20),

            //Animation for different weathers
            Lottie.asset(getWeatherAnimation(mainWeather), width: 200, height: 200),
            const SizedBox(height: 10),

            //Weather description
            Text(description, style: const TextStyle(fontSize: 18, color: Colors.black54)),
            const SizedBox(height: 20),

            //Line divider
            const Divider(height: 20, thickness: 2, indent: 10, color: Colors.black),

            //Max and min temperatures
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Min: ${minTemp.toStringAsFixed(1)} $unit", style: const TextStyle(fontSize: 18, color: Colors.black54)),
                Text("Max: ${maxTemp.toStringAsFixed(1)} $unit", style: const TextStyle(fontSize: 18, color: Colors.black54)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
