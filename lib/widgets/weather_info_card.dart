import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class WeatherInfoCard extends StatelessWidget {
  final IconData icon;
  final String temp;
  final String title;

  const WeatherInfoCard({super.key, required this.icon, required this.temp, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(

      width: 90,

      padding: const EdgeInsets.symmetric(vertical: 20),

      decoration: BoxDecoration(color: Colors.white.withOpacity(0.08), borderRadius: BorderRadius.circular(18)),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(icon, color: Colors.white, size: 35),

          Gap(10),

          Text(temp, style: const TextStyle(color: Colors.white, fontSize: 20)),

          Gap(5),

          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}
