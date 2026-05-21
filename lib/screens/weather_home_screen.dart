import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../provider/weather_app_provider.dart';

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

          return Padding(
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

                      Text("Humidity: $humidity%", style: const TextStyle(color: Colors.white70, fontSize: 18)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
