import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class WeatherDayTile extends StatelessWidget {
  const WeatherDayTile({super.key, required this.day, required this.weather, required this.percentage, required this.icon});

  final String day;
  final String weather;
  final String percentage;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(day, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500)),
              Text(weather, style: const TextStyle(color: Colors.white70, fontSize: 18)),
            ],
          ),

          Row(
            children: [
              Icon(icon, color: Colors.white, size: 24),
              Gap(10),
              Text(percentage, style: const TextStyle(color: Colors.white, fontSize: 18)),
            ],
          ),
        ],
      ),
    );
  }
}
