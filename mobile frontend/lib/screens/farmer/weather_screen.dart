import 'package:flutter/material.dart';
import '../../config/colors.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: OliveColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Current Weather Main Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [OliveColors.primary, OliveColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: OliveColors.primary.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Sfax, Tunisie',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontFamily: 'Work Sans',
                        ),
                      ),
                      Icon(Icons.location_on, color: Colors.white70, size: 20),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '28°C',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Work Sans',
                            ),
                          ),
                          Text(
                            'Ensoleillé',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                              fontFamily: 'Work Sans',
                            ),
                          ),
                        ],
                      ),
                      Icon(Icons.wb_sunny, color: Colors.orange[300], size: 64),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _WeatherDetailItem(icon: Icons.water_drop, value: '45%', label: 'Humidité'),
                      _WeatherDetailItem(icon: Icons.air, value: '15 km/h', label: 'Vent'),
                      _WeatherDetailItem(icon: Icons.thermostat, value: '25°C', label: 'Ressenti'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Disease Risk Warning
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3F3),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: OliveColors.danger.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded, color: OliveColors.danger, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Risque de maladies',
                          style: TextStyle(
                            color: OliveColors.danger,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Work Sans',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Les conditions actuelles (humidité > 40%) favorisent le développement de l\'oeil de paon.',
                          style: TextStyle(
                            color: OliveColors.danger.withOpacity(0.8),
                            fontSize: 12,
                            fontFamily: 'Work Sans',
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),
            // 5 Day Forecast
            const Text(
              'Prévisions 5 jours',
              style: TextStyle(
                fontFamily: 'Work Sans',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: OliveColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            Column(
              children: [
                _ForecastItem(day: 'Demain', temp: '29°C', icon: Icons.wb_sunny),
                _ForecastItem(day: 'Mercredi', temp: '27°C', icon: Icons.cloud),
                _ForecastItem(day: 'Jeudi', temp: '25°C', icon: Icons.water_drop),
                _ForecastItem(day: 'Vendredi', temp: '26°C', icon: Icons.wb_sunny),
                _ForecastItem(day: 'Samedi', temp: '28°C', icon: Icons.wb_sunny),
              ],
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

class _WeatherDetailItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _WeatherDetailItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: 'Work Sans',
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10,
            fontFamily: 'Work Sans',
          ),
        ),
      ],
    );
  }
}

class _ForecastItem extends StatelessWidget {
  final String day;
  final String temp;
  final IconData icon;

  const _ForecastItem({
    required this.day,
    required this.temp,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: OliveColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: OliveColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              day,
              style: const TextStyle(
                fontFamily: 'Work Sans',
                fontWeight: FontWeight.w600,
                color: OliveColors.textPrimary,
              ),
            ),
          ),
          Icon(icon, color: OliveColors.primary, size: 24),
          SizedBox(
            width: 50,
            child: Text(
              temp,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontFamily: 'Work Sans',
                fontWeight: FontWeight.bold,
                color: OliveColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
