import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFFDEFF4),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // =====================
              // NAMA KOTA
              // =====================
              const Text(
                'Malang',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 20),

              // =====================
              // SUHU UTAMA
              // =====================
              const Text(
                '25°',
                style: TextStyle(
                  fontSize: 90,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 50),

              // =====================
              // PRAKIRAAN CUACA
              // =====================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [

                  // Minggu
                  WeatherItem(
                    day: 'Minggu',
                    icon: Icons.sunny,
                    temp: '20°C',
                  ),

                  // Senin
                  WeatherItem(
                    day: 'Senin',
                    icon: Icons.cloudy_snowing,
                    temp: '23°C',
                  ),

                  // Selasa
                  WeatherItem(
                    day: 'Selasa',
                    icon: Icons.cloud,
                    temp: '22°C',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// =====================
/// WIDGET ITEM CUACA
/// =====================
class WeatherItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  const WeatherItem({
    super.key,
    required this.day,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          day,
          style: const TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 8),
        Icon(
          icon,
          size: 32,
        ),
        const SizedBox(height: 8),
        Text(
          temp,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}
