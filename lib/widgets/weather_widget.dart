// lib/widgets/weather_widget.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testing_app/view_models/view_model.dart';
import 'package:testing_app/models/weather_model.dart'; // Weather model

class WeatherWidget extends StatelessWidget {
  const WeatherWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<WeatherViewModel, Weather?>(
      selector: (_, vm) => vm.weather,
      builder: (context, reading, child) {
        if (reading == null) return const SizedBox.shrink();
        final city = context.read<WeatherViewModel>().city;

        // Mock hourly and daily lists based on current temperature when API lacks them
        final now = DateTime.now();
        final hourly = List.generate(12, (i) {
          final temp = reading.temperature + (i - 4) * 1.5;
          final time = now.add(Duration(hours: i));
          return {'time': time, 'temp': temp};
        });
        final weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
        final daily = List.generate(7, (i) {
          final day = now.add(Duration(days: i));
          final high = reading.temperature + (i % 3) * 2.0 + 1.0;
          final low = reading.temperature - (i % 3) * 1.5 - 1.0;
          return {'day': weekdays[day.weekday % 7], 'high': high, 'low': low};
        });

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.08),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    city,
                    style: const TextStyle(color: Colors.white70, fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if (reading.icon.isNotEmpty)
                        Image.network(
                          'https://openweathermap.org/img/wn/${reading.icon}@2x.png',
                          width: 100,
                          height: 100,
                        ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${reading.temperature.toStringAsFixed(0)}°',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 64,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            reading.main,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // small info row
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 12,
                    runSpacing: 8,
                    children: [
                      _InfoTile(
                        label: 'Feels',
                        value: '${reading.feelsLike.toStringAsFixed(0)}°',
                      ),
                      _InfoTile(
                        label: 'Humidity',
                        value: '${reading.humidity}%',
                      ),
                      _InfoTile(
                        label: 'Wind',
                        value: '${reading.windSpeed.toStringAsFixed(1)} m/s',
                      ),
                      _InfoTile(
                        label: 'Pressure',
                        value: '${reading.pressure} hPa',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            // Hourly scroll
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: hourly.length,
                itemBuilder: (context, index) {
                  final h = hourly[index];
                  final time = h['time'] as DateTime;
                  final temp = h['temp'] as double;
                  return Container(
                    width: 88,
                    margin: EdgeInsets.only(
                      right: index == hourly.length - 1 ? 0 : 12,
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(255, 255, 255, 0.06),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${time.hour.toString().padLeft(2, '0')}:00',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        Icon(
                          _mapIconToCondition(reading.icon),
                          color: Colors.white,
                          size: 28,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${temp.toStringAsFixed(0)}°',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 18),

            // 7-day forecast
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.04),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: List.generate(daily.length, (i) {
                  final d = daily[i];
                  return Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              d['day'] as String,
                              style: const TextStyle(color: Colors.white70),
                            ),
                          ),
                          Icon(
                            _mapHeatToIcon(d['high'] as double),
                            color: Colors.white70,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${(d['high'] as double).toStringAsFixed(0)}° / ${(d['low'] as double).toStringAsFixed(0)}°',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      if (i != daily.length - 1)
                        const Divider(color: Colors.white12, height: 18),
                    ],
                  );
                }),
              ),
            ),
          ],
        );
      },
    );
  }
}

class TextWidget extends StatelessWidget {
  const TextWidget({super.key, required this.weather});

  final String weather;

  @override
  Widget build(BuildContext context) {
    return Text(
      weather,
      style: Theme.of(context).textTheme.headlineSmall,
      textAlign: TextAlign.center,
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Color.fromRGBO(255, 255, 255, 0.04),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

IconData _mapIconToCondition(String icon) {
  if (icon.contains('d')) return Icons.wb_sunny;
  if (icon.contains('n')) return Icons.nights_stay;
  return Icons.cloud;
}

IconData _mapHeatToIcon(double temp) {
  if (temp > 25) return Icons.wb_sunny;
  if (temp > 15) return Icons.wb_cloudy;
  return Icons.ac_unit;
}
