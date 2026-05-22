import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WeatherDetailText extends StatelessWidget {
  const WeatherDetailText({super.key, required this.temp, required this.title});

  final String temp;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(temp,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black
        ),
        ),
        Text(title,
          style: TextStyle(
              fontSize: 12,
              color: Colors.black
          ),
        )
      ],
    );
  }
}
