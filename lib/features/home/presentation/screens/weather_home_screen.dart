import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../provider/weather_app_provider.dart';
import '../widgets/weather_day_tile.dart';
import '../widgets/weather_info_card.dart';

class WeatherHomeScreen extends StatefulWidget {
  const WeatherHomeScreen({super.key});

  @override
  State<WeatherHomeScreen> createState() => _WeatherHomeScreenState();
}

class _WeatherHomeScreenState extends State<WeatherHomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<WeatherAppProvider>().getDataByLatLong();
    });
  }

  String formatTime(int? timestamp) {
    if (timestamp == null) return '';

    final dateTime = DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);

    return DateFormat('hh:mm a').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff3D2C8D),

      appBar: AppBar(backgroundColor: const Color(0xff3D2C8D), elevation: 0),

      body: Consumer<WeatherAppProvider>(
        builder: (context, value, child) {
          if (value.isLoading) {
            return const Center(child: CircularProgressIndicator(color: Colors.white));
          }

          if (value.errorMessage != null) {
            return Center(child: Text(value.errorMessage!, style: const TextStyle(color: Colors.white)));
          }

          final weather = value.weatherModel;

          final city = weather?.name ?? '';

          final temp = weather?.main?.temp ?? 0;

          final humidity = weather?.main?.humidity ?? 0;

          final condition = weather?.weather?[0].main ?? '';

          final wind = weather?.wind?.speed ?? 0;

          final sunset = weather?.sys?.sunset;

          final sunrise = weather?.sys?.sunrise;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(city, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),

                  const Gap(30),

                  Container(
                    width: double.infinity,

                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(color: const Color(0xff2B1F70), borderRadius: BorderRadius.circular(30)),

                    child: Column(
                      children: [
                        const Icon(Icons.cloud, size: 90, color: Colors.white),

                        const Gap(20),

                        Text(condition, style: const TextStyle(color: Colors.white, fontSize: 26)),

                        const Gap(20),

                        Text("${temp.toStringAsFixed(1)}°C", style: const TextStyle(color: Colors.white, fontSize: 50, fontWeight: FontWeight.bold)),

                        const Gap(20),

                        Row(
                          children: [
                            Text("Humidity: $humidity%", style: const TextStyle(color: Colors.white70, fontSize: 18)),

                            const Spacer(),

                            Text("Wind: ${wind.toStringAsFixed(1)} km/h", style: const TextStyle(color: Colors.white70, fontSize: 18)),
                          ],
                        ),

                        const Gap(30),

                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),

                          child: Row(
                            children: [
                              Column(
                                children: [
                                  const Icon(Icons.wb_sunny, color: Colors.orange, size: 26),

                                  const Gap(8),

                                  Text("Sunrise", style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),

                                  const Gap(5),

                                  Text(formatTime(sunrise), style: const TextStyle(color: Colors.white70, fontSize: 14)),
                                ],
                              ),

                              const Spacer(),

                              Column(
                                children: [
                                  const Icon(Icons.nightlight_round, color: Colors.white, size: 26),

                                  const Gap(8),

                                  Text("Sunset", style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),

                                  const Gap(5),

                                  Text(formatTime(sunset), style: const TextStyle(color: Colors.white70, fontSize: 14)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(30),

                  Row(
                    children: [
                      Text("Today", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                      Spacer(),
                      GestureDetector(
                        onTap: () {},
                        child: Text("Next Week", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white70)),
                      ),
                    ],
                  ),
                  Gap(15),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        WeatherInfoCard(icon: Icons.sunny, title: 'sunny', value: '42°'),
                        Gap(15),
                        WeatherInfoCard(icon: Icons.cloud, title: 'cloud', value: '30°'),
                        Gap(15),
                        WeatherInfoCard(icon: Icons.thunderstorm, title: 'rain', value: '22°'),
                        Gap(15),
                        WeatherInfoCard(icon: Icons.sunny, title: 'sunny', value: '42°'),
                      ],
                    ),
                  ),
                  Gap(30),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
