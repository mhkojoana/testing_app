// lib/screens/weather_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testing_app/view_models/view_model.dart';
import 'package:testing_app/widgets/weather_widget.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Align(
        alignment: Alignment.topCenter,
        child: SizedBox(
          width: screenWidth > 428 ? 428 : screenWidth,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF2B5876), Color(0xFF4E4376)],
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Search Row
                    Row(
                      children: [
                        Expanded(
                          child: Selector<WeatherViewModel, bool>(
                            selector: (_, vm) => vm.isLoading,
                            builder: (context, isLoading, child) {
                              return TextField(
                                decoration: InputDecoration(
                                  hintText: 'Enter city',
                                  filled: true,
                                  fillColor: Color.fromRGBO(
                                    255,
                                    255,
                                    255,
                                    0.12,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                style: const TextStyle(color: Colors.white),
                                onChanged: (value) =>
                                    context.read<WeatherViewModel>().city =
                                        value,
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Selector<WeatherViewModel, bool>(
                          selector: (_, vm) => vm.isLoading,
                          builder: (context, isLoading, _) {
                            return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white24,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: isLoading
                                  ? null
                                  : () => context
                                        .read<WeatherViewModel>()
                                        .fetchWeather(),
                              child: isLoading
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.search),
                            );
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    const WeatherWidget(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
