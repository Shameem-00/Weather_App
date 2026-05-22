import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class WeatherInfoCard extends StatelessWidget {

  final IconData icon;

  final String value;

  final String title;

  final Color iconColor;

  const WeatherInfoCard({
    super.key,
    required this.icon,
    required this.value,
    required this.title,
    this.iconColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: 100,

      padding: const EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 12,
      ),

      decoration: BoxDecoration(

        color: Colors.white.withOpacity(0.08),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(
          color: Colors.white.withOpacity(0.1),
        ),

      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [

          Container(

            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
            ),

            child: Icon(
              icon,
              color: iconColor,
              size: 30,
            ),
          ),

          const Gap(15),

          Text(
            value,
            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Gap(10),

          Text(
            title,
            textAlign: TextAlign.center,

            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}