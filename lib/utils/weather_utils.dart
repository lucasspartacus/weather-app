import 'package:flutter/material.dart';

String getWeatherAnimation(String? main) {
  if (main == null) return 'assets/sunny.json';
  switch (main.toLowerCase()) {
    case 'clouds':
    case 'mist':
    case 'smoke':
    case 'haze':
    case 'dust':
    case 'fog':
      return 'assets/windy.json';
    case 'rain':
    case 'drizzle':
      return 'assets/partly.json';
    case 'thunderstorm':
      return 'assets/storm.json';
    case 'clear':
      return 'assets/sunny.json';
    default:
      return 'assets/sunny.json';
  }
}

LinearGradient getWeatherBackground(String? main) {
  if (main == null) {
    return LinearGradient(
      colors: [
        Colors.lightBlueAccent.withOpacity(0.3),
        Colors.white.withOpacity(0.9),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );
  }

  switch (main.toLowerCase()) {
    case 'clouds':
    case 'mist':
    case 'smoke':
    case 'haze':
    case 'dust':
    case 'fog':
    case 'rain':
    case 'drizzle':
      return LinearGradient(
        colors: [
          const Color.fromARGB(255, 94, 95, 95).withOpacity(0.3),
          Colors.white.withOpacity(0.9),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    case 'thunderstorm':
      return LinearGradient(
        colors: [
          const Color.fromARGB(255, 8, 0, 113).withOpacity(0.8),
          const Color.fromARGB(255, 0, 0, 0).withOpacity(0.3),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    default:
      return LinearGradient(
        colors: [
          Colors.lightBlueAccent.withOpacity(0.3),
          Colors.white.withOpacity(0.9),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
  }
}

Color getTempColor(double? tempCelsius) {
  if (tempCelsius != null) {
    if (tempCelsius > 30) return Colors.deepOrange[600]!;
    if (tempCelsius < 15) return Colors.lightBlue[200]!;
  }
  return Colors.white;
}
