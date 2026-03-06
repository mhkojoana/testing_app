import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:testing_app/models/weather_model.dart';

class WeatherService {
  static const String _apiKey = '14259649782ad9e0fc631ca9a7ad1596';

  Future<Weather?> fetchWeather(String city) async {
    final url =
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$_apiKey&units=metric';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return Weather.fromJson(data, data['timezone']);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}
