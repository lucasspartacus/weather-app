import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../services/weather_service.dart';
import '../widgets/hourly_forecast_card.dart';
import '../widgets/weather_card.dart';
import '../utils/weather_utils.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _weatherService = WeatherService();
  Map<String, dynamic>? _weather;
  List<dynamic>? _hourly;
  bool _loading = true;
  String? _error;
  bool _isCelsius = true;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _error = "Location services are disabled");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _error = "Location permissions are denied");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() => _error =
            "Location permissions are permanently denied. Please enable them.");
        return;
      }

      final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      final weatherData = await _weatherService.getWeather(
          position.latitude, position.longitude);

      final hourlyData = await _weatherService.getHourlyWeather(
          position.latitude, position.longitude);

      setState(() {
        _weather = weatherData;
        _hourly = hourlyData;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = "Failed to fetch weather: $e";
        _loading = false;
      });
    }
  }

  double _convertTemp(double temp) {
    return _isCelsius ? temp : (temp * 9 / 5) + 32;
  }

  String _tempUnit() => _isCelsius ? "°C" : "°F";

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_error != null) {
      return Scaffold(
        body: Center(
          child: Text(_error!, style: const TextStyle(color: Colors.red)),
        ),
      );
    }

    final tempC = _weather!["main"]["temp"];
    final desc = _weather!["weather"][0]["description"];
    final mainWeather = _weather!["weather"][0]["main"];
    final city = _weather!["name"];
    final temp = _convertTemp(tempC);

    double minTemp;
    double maxTemp;

    if (_hourly != null && _hourly!.isNotEmpty) {
      final now = DateTime.now();
      final todayHourly = _hourly!.where((h) {
        final dt = DateTime.fromMillisecondsSinceEpoch(h["dt"] * 1000).toLocal();
        return dt.day == now.day && dt.month == now.month && dt.year == now.year;
      }).toList();

      if (todayHourly.isNotEmpty) {
        final temps = todayHourly.map((h) => h["main"]["temp"].toDouble());
        minTemp = _convertTemp(temps.reduce((a, b) => a < b ? a : b));
        maxTemp = _convertTemp(temps.reduce((a, b) => a > b ? a : b));
      } else {
        minTemp = _convertTemp(_weather!["main"]["temp_min"].toDouble());
        maxTemp = _convertTemp(_weather!["main"]["temp_max"].toDouble());
      }
    } else {
      minTemp = _convertTemp(_weather!["main"]["temp_min"].toDouble());
      maxTemp = _convertTemp(_weather!["main"]["temp_max"].toDouble());
    }

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        
        child: SafeArea(
          child: Center(
            
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Column(
                  children: [
                      
                    //Currently weather card
                    WeatherCard(
                      city: city,
                      temp: temp,
                      tempCelsius: tempC,
                      unit: _tempUnit(),
                      isCelsius: _isCelsius,
                      onUnitToggle: (value) => setState(() => _isCelsius = !value),
                      mainWeather: mainWeather,
                      description: desc,
                      minTemp: minTemp,
                      maxTemp: maxTemp,
                    ),
                    const SizedBox(height: 20),

                    if (_hourly != null)
                    // Hourly weather card
                      HourlyForecastCard(
                        hourlyData: _hourly!,
                        isCelsius: _isCelsius,
                        convertTemp: _convertTemp,
                        tempUnit: _tempUnit(),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
