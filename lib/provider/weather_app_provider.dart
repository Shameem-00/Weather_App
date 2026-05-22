import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../core/service/weather_service.dart';
import '../model/weather_model.dart';


class WeatherAppProvider extends ChangeNotifier {
  WeatherModel? weatherModel;

  bool isLoading = false;

  String? errorMessage;

  final WeatherService _weatherService = WeatherService();

  final GeolocatorPlatform _geolocatorPlatform = GeolocatorPlatform.instance;

  Future<bool> _handlePermission() async {
    LocationPermission permission = await _geolocatorPlatform.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await _geolocatorPlatform.requestPermission();

      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return false;
    }

    return true;
  }

  Future<Position?> _getCurrentPosition() async {
    final hasPermission = await _handlePermission();

    if (!hasPermission) {
      BotToast.showText(text: "Location permission denied");

      return null;
    }

    return await _geolocatorPlatform.getCurrentPosition();
  }

  Future<void> getDataByLatLong() async {
    try {
      isLoading = true;

      errorMessage = null;

      notifyListeners();

      final position = await _getCurrentPosition();

      if (position == null) {
        isLoading = false;

        notifyListeners();

        return;
      }

      weatherModel = await _weatherService.getWeather(lat: position.latitude, lon: position.longitude);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;

      notifyListeners();
    }
  }
}
