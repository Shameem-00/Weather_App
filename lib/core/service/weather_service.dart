import 'package:http/http.dart' as http;


import '../../env/env.dart';
import '../../model/weather_model.dart';

class WeatherService {

  Future<WeatherModel?> getWeather({
    required double lat,
    required double lon,
  }) async {

    print(Env.apiKey);
    final url =
        "${Env.baseUrl}${Env.currentWeatherEndpoint}"
        "?lat=$lat"
        "&lon=$lon"
        "&appid=${Env.apiKey}"
        "&units=${Env.units}";

    final response =
    await http.get(Uri.parse(url));

    print("STATUS CODE: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      return weatherModelFromJson(response.body);
    }

    throw Exception(response.body);
  }
}