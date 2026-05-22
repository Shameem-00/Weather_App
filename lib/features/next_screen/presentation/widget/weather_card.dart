import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:weather_app/features/next_screen/presentation/widget/weather_detail_text.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xffD6E9F8), borderRadius: BorderRadius.circular(18)),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Monday", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                Text("SUNNY", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),

                Gap(30),


                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  children: [
                    WeatherDetailText(
                        temp: '29°',
                        title: 'WINDY'),
                    Gap(15),

                    WeatherDetailText(
                        temp: '35°',
                        title: 'CLOUDY'),
                    Gap(15),
                    WeatherDetailText(
                      temp: '42°',
                      title: 'SUNNY',
                    ),
                  ],
                ),
                Gap(15),
                Text(
                  "Bangalore\nINDIA",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),

              ],
            ),
          ),
          Gap(20),
          Column(
            children: [
              Icon(
                Icons.wb_sunny,
                size: 90,
                color: Colors.orange,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
