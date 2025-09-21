// Hourly weather card

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import '../utils/weather_utils.dart';


final String formattedDate = DateFormat('dd/MM').format(DateTime.now());
class HourlyForecastCard extends StatelessWidget {
  final List<dynamic> hourlyData;
  final bool isCelsius;
  final double Function(double) convertTemp;
  final String tempUnit;

  const HourlyForecastCard({
    super.key,
    required this.hourlyData,
    required this.isCelsius,
    required this.convertTemp,
    required this.tempUnit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(36)),

      child: Container(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Today",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  formattedDate,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
           
            //Line divider
            const Divider(height: 20, thickness: 2, indent: 10, color: Colors.black),

            //Card with the temperatus for the rest of days
            SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: hourlyData.length >= 7 ? 6 : hourlyData.length - 1,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                itemBuilder: (context, index) {
                  final hour = hourlyData[index + 1];
                  final time = DateFormat.Hm().format(
                    DateTime.fromMillisecondsSinceEpoch(hour["dt"] * 1000).toLocal(),
                  );
                  final temp = convertTemp(hour["main"]["temp"].toDouble());
                  final weather = hour["weather"][0]["main"];

                  return Container(
                    width: 80,
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: getWeatherBackground(weather),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [

                        //Time text
                        Text(time, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),

                        //Weather description
                        Lottie.asset(getWeatherAnimation(weather), width: 40, height: 40),

                        //Temperature text
                        Text("${temp.toStringAsFixed(0)}$tempUnit", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
