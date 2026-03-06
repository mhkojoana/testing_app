import 'package:flutter/material.dart';
import 'package:testing_app/models/weather_model.dart';
import 'package:testing_app/services/weather_service.dart';

class WeatherViewModel with ChangeNotifier {
  final WeatherService _weatherService = WeatherService();

  Weather? _weather;
  Weather? get weather => _weather;
  String city = 'Welkom';
  bool _isLoading = false;
  String _errorMessage = '';

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  void startLoading(String message) {
    _isLoading = true;
    _errorMessage = message;
    notifyListeners();
  }

  void stopLoading() {
    _isLoading = false;
    _errorMessage = '';
    notifyListeners();
  }

  void fetchWeather() async {
    startLoading('Fetching $city\'s weather...');
    final weather = await _weatherService.fetchWeather(city);
    if (weather != null) {
      _weather = weather;
    } else {
      _errorMessage = 'Failed to fetch weather data';
    }
    stopLoading();
  }
}
