class DailyForecast {
  final DateTime date;
  final double minTemp;
  final double maxTemp;
  final String condition; // e.g., "Ensoleillé", "Nuageux", "Pluie"

  DailyForecast({
    required this.date,
    required this.minTemp,
    required this.maxTemp,
    required this.condition,
  });
}

class WeatherData {
  final double temperature;
  final int humidity; // percentage
  final double windSpeed; // km/h
  final String condition;
  final List<DailyForecast> forecast;

  WeatherData({
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.condition,
    required this.forecast,
  });
}
