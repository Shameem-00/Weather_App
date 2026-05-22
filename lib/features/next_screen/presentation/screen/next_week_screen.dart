import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:weather_app/features/home/presentation/screens/weather_home_screen.dart';
import 'package:weather_app/features/next_screen/presentation/widget/weather_card.dart';
import '../../../home/presentation/widgets/weather_day_tile.dart';

class NextWeekScreen extends StatelessWidget {
  const NextWeekScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff3D2C8D),
      appBar: AppBar(
        backgroundColor: Color(0xff3D2C8D),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context, MaterialPageRoute(builder: (_) => WeatherHomeScreen()));
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.person_outline, color: Colors.white))],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Next 7 days', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w500)),
              Gap(20),
              WeatherCard(),
              Gap(30),
              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  WeatherDayTile(day: 'Tuesday', weather: 'Cloudy', percentage: '29%', icon: Icons.cloud),

                  WeatherDayTile(day: 'Wednesday', weather: 'Sunny', percentage: '45%', icon: Icons.wb_sunny),

                  WeatherDayTile(day: 'Thursday', weather: 'Windy', percentage: '64%', icon: Icons.ac_unit),

                  WeatherDayTile(day: 'Friday', weather: 'Rainy', percentage: '12%', icon: Icons.ac_unit),

                  WeatherDayTile(day: 'Saturday', weather: 'Sunny', percentage: '57%', icon: Icons.wb_sunny),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
