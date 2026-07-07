import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  Future<Map<String, dynamic>?> getWeatherForCity(String cityName) async {
    try {
      // turn city in coordinates
      final geoUrl = 'https://geocoding-api.open-meteo.com/v1/search?name=$cityName&count=1&format=json';
      final geoResponse = await http.get(Uri.parse(geoUrl));
      final geoData = jsonDecode(geoResponse.body);

      if (geoData['results'] == null || geoData['results'].isEmpty) {
        return null; 
      }
      final lat = geoData['results'][0]['latitude'];
      final lon = geoData['results'][0]['longitude'];
      final actualCityName = geoData['results'][0]['name'];
      // catch current and hourly weather 
      final weatherUrl = 'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current=temperature_2m,apparent_temperature,weather_code&hourly=temperature_2m,weather_code&forecast_days=1';
      final weatherResponse = await http.get(Uri.parse(weatherUrl));
      final weatherData = jsonDecode(weatherResponse.body);
      List<dynamic> times = weatherData['hourly']['time'];
      List<dynamic> temps = weatherData['hourly']['temperature_2m'];
      List<dynamic> codes = weatherData['hourly']['weather_code'];  
      List<Map<String, dynamic>> hourlyList = [];
      for (int i = 0; i < 10; i++) {
        DateTime dateTime = DateTime.parse(times[i]);
        int hour = dateTime.hour;
        String formattedTime;
        if (i == 0) {
          formattedTime = "Now";
        } else {
          String amPm = hour >= 12 ? "PM" : "AM";
          int displayHour = hour % 12;
          if (displayHour == 0) displayHour = 12; 
          formattedTime = "$displayHour $amPm";
        }
        hourlyList.add({
          'time': formattedTime,
          'temp': "${temps[i].round()}°",
          'weatherCode': codes[i],
        });
      }
      // return everything 
      return {
        'cityName': actualCityName,
        'temperature': weatherData['current']['temperature_2m'].round().toString(),
        'feelsLike': weatherData['current']['apparent_temperature'].round().toString(),
        'weatherCode': weatherData['current']['weather_code'],
        'hourlyForecasts': hourlyList, 
      };
    } catch (e) {
      print("Error fetching weather: $e");
      return null;
    }
  }
}