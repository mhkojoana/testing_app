import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:testing_app/screens/weather_screen.dart';
import 'package:testing_app/view_models/view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => WeatherViewModel()..fetchWeather(),
        ),
      ],
      child: MaterialApp(
        title: 'Weather App',
        theme: ThemeData(
          brightness: Brightness.dark, // Set dark mode
          scaffoldBackgroundColor: Colors.black87, // Darker background
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.dark,
          ),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Colors.white),
            bodyMedium: TextStyle(color: Colors.white70),
            titleLarge: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            headlineMedium: TextStyle(color: Colors.white),
            headlineSmall: TextStyle(color: Colors.white70),
          ),
        ),
        debugShowCheckedModeBanner: false,
        home: WeatherScreen(),
      ),
    );
  }
}
