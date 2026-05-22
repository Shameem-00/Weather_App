import 'package:flutter/material.dart';

class TimeWeatherCard extends StatelessWidget {
  final String time;
  final String temp;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const TimeWeatherCard({super.key, required this.time, required this.temp, required this.icon, required this.onTap, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(color: isSelected ? Colors.white : const Color(0xff2B1F70), borderRadius: BorderRadius.circular(20)),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(time, style: TextStyle(color: isSelected ? Colors.black : Colors.white)),

            Icon(icon, color: isSelected ? Colors.orange : Colors.white, size: 30),

            Text(temp, style: TextStyle(color: isSelected ? Colors.black : Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
