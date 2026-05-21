import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {

  static String get apiKey =>
      dotenv.env['API_KEY'] ?? '';

  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? '';

  static String get currentWeatherEndpoint =>
      dotenv.env['CURRENT_WEATHER_ENDPOINT'] ?? '';

  static String get units =>
      dotenv.env['UNITS'] ?? 'metric';
}