import 'package:flutter/material.dart';
import '../models/weather_data.dart';
import '../data/mock_weather.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  static const _primaryGreen = Color(0xFF1B5E20);
  static const _lightGreen = Color(0xFF4CAF50);

  String _calculateRiskLevel(double temp, int humidity) {
    if (temp >= 20 && temp <= 30 && humidity >= 75) {
      return 'Élevé';
    } else if (humidity >= 60) {
      return 'Modéré';
    } else {
      return 'Faible';
    }
  }

  Color _getRiskColor(String risk) {
    switch (risk) {
      case 'Élevé':
        return Colors.red;
      case 'Modéré':
        return Colors.orange;
      case 'Faible':
      default:
        return Colors.green;
    }
  }

  String _getRiskExplanation(String risk) {
    switch (risk) {
      case 'Élevé':
        return 'L\'humidité et la température actuelles sont idéales pour le développement rapide de maladies fongiques (comme le mildiou).';
      case 'Modéré':
        return 'Les conditions sont moyennement favorables au développement de pathogènes. Une vigilance est conseillée.';
      case 'Faible':
      default:
        return 'Les conditions météorologiques actuelles ne sont pas particulièrement favorables aux maladies fongiques.';
    }
  }

  List<String> _getRiskTips(String risk) {
    switch (risk) {
      case 'Élevé':
        return [
          'Évitez absolument d\'arroser le feuillage',
          'Assurez une excellente aération entre les plants',
          'Inspectez quotidiennement les feuilles inférieures',
          'Appliquez un traitement préventif si nécessaire'
        ];
      case 'Modéré':
        return [
          'Arrosez uniquement au pied des plantes',
          'Surveillez l\'apparition de petites taches',
          'Retirez les feuilles touchant le sol'
        ];
      case 'Faible':
      default:
        return [
          'Maintenez votre routine d\'irrigation habituelle',
          'Paillez le sol pour conserver l\'humidité au pied'
        ];
    }
  }

  IconData _getWeatherIcon(String condition) {
    final lowerCond = condition.toLowerCase();
    if (lowerCond.contains('soleil') || lowerCond.contains('ensoleillé') || lowerCond.contains('clair')) {
      return Icons.wb_sunny;
    } else if (lowerCond.contains('pluie') || lowerCond.contains('averse')) {
      return Icons.water_drop;
    } else if (lowerCond.contains('orage')) {
      return Icons.thunderstorm;
    } else if (lowerCond.contains('nuage')) {
      return Icons.cloud;
    } else {
      return Icons.wb_cloudy;
    }
  }

  @override
  Widget build(BuildContext context) {
    final weather = mockWeather;
    final riskLevel = _calculateRiskLevel(weather.temperature, weather.humidity);
    final riskColor = _getRiskColor(riskLevel);

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text(
          'Météo & Risques',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: _primaryGreen,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Current Weather Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [_primaryGreen, _lightGreen],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: _primaryGreen.withOpacity(0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(_getWeatherIcon(weather.condition), size: 64, color: Colors.white),
                  const SizedBox(height: 12),
                  Text(
                    '${weather.temperature.toStringAsFixed(1)}°C',
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white, height: 1.1),
                  ),
                  Text(
                    weather.condition,
                    style: const TextStyle(fontSize: 18, color: Colors.white70, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _WeatherDetailInfo(icon: Icons.water_drop, label: 'Humidité', value: '${weather.humidity}%'),
                      Container(width: 1, height: 40, color: Colors.white30),
                      _WeatherDetailInfo(icon: Icons.air, label: 'Vent', value: '${weather.windSpeed} km/h'),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Disease Risk Card
                  const Text(
                    'Évaluation des Risques',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: riskColor.withOpacity(0.3), width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: riskColor.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: riskColor.withOpacity(0.15),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.warning_amber_rounded, color: riskColor, size: 28),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Risque de maladies fongiques',
                                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                                  ),
                                  Text(
                                    riskLevel.toUpperCase(),
                                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: riskColor),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Divider(),
                        ),
                        Text(
                          _getRiskExplanation(riskLevel),
                          style: TextStyle(fontSize: 15, color: Colors.grey.shade800, height: 1.4),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Conseils recommandés :',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        ..._getRiskTips(riskLevel).map((tip) => Padding(
                          padding: const EdgeInsets.only(bottom: 6.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.check_circle, size: 16, color: riskColor),
                              const SizedBox(width: 8),
                              Expanded(child: Text(tip, style: TextStyle(color: Colors.grey.shade700))),
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Forecast Section
                  const Text(
                    'Prévisions (5 jours)',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: weather.forecast.map((dayForecast) {
                        final daysMap = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
                        final dayName = daysMap[dayForecast.date.weekday - 1];
                        final dateStr = '${dayForecast.date.day}/${dayForecast.date.month}';
                        
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: 70,
                                child: Text(
                                  '$dayName $dateStr',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(_getWeatherIcon(dayForecast.condition), size: 20, color: Colors.blueGrey),
                                  const SizedBox(width: 8),
                                  SizedBox(
                                    width: 80,
                                    child: Text(
                                      dayForecast.condition,
                                      style: TextStyle(color: Colors.grey.shade700, fontSize: 12),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    '${dayForecast.maxTemp.toInt()}°',
                                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${dayForecast.minTemp.toInt()}°',
                                    style: TextStyle(color: Colors.grey.shade500, fontSize: 15),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeatherDetailInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _WeatherDetailInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}
