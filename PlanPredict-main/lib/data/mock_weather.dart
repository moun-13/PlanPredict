import '../models/weather_data.dart';

final mockWeather = WeatherData(
  temperature: 28.5,
  humidity: 82, // Humidité élevée propice aux champignons
  windSpeed: 12.0,
  condition: "Partiellement nuageux",
  forecast: [
    DailyForecast(
      date: DateTime.now().add(const Duration(days: 1)),
      minTemp: 18.0,
      maxTemp: 27.0,
      condition: "Nuageux",
    ),
    DailyForecast(
      date: DateTime.now().add(const Duration(days: 2)),
      minTemp: 19.0,
      maxTemp: 29.0,
      condition: "Orages",
    ),
    DailyForecast(
      date: DateTime.now().add(const Duration(days: 3)),
      minTemp: 17.0,
      maxTemp: 26.0,
      condition: "Pluie",
    ),
    DailyForecast(
      date: DateTime.now().add(const Duration(days: 4)),
      minTemp: 16.0,
      maxTemp: 24.0,
      condition: "Éclaircies",
    ),
    DailyForecast(
      date: DateTime.now().add(const Duration(days: 5)),
      minTemp: 15.0,
      maxTemp: 25.0,
      condition: "Ensoleillé",
    ),
  ],
);
