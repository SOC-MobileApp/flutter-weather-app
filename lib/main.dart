import 'package:flutter/material.dart';
import 'weather_screen.dart';
import 'weather_service.dart';
import 'weather_mapper.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      theme: ThemeData(fontFamily: 'Inter'),
      home: const MainWeatherController(),
    );
  }
}
class MainWeatherController extends StatefulWidget {
  const MainWeatherController({super.key});

  @override
  State<MainWeatherController> createState() => _MainWeatherControllerState();
}
class _MainWeatherControllerState extends State<MainWeatherController> {
  final WeatherService _weatherService = WeatherService();
  final TextEditingController _searchController = TextEditingController();
  bool isLoading = false;
  String currentCity = "Los Angeles";
  String currentTemp = "32";
  String currentFeelsLike = "30";
  WeatherStateData uiData = WeatherMapper.getWeatherData(0);
  List<Map<String, dynamic>> currentHourlyForecasts = [
    {'time': 'Now', 'temp': '32°', 'weatherCode': 0},
    {'time': '1 AM', 'temp': '31°', 'weatherCode': 0},
    {'time': '2 AM', 'temp': '30°', 'weatherCode': 0},
    {'time': '3 AM', 'temp': '29°', 'weatherCode': 0},
    {'time': '4 AM', 'temp': '28°', 'weatherCode': 0},
    {'time': '5 AM', 'temp': '27°', 'weatherCode': 0},
    {'time': '6 AM', 'temp': '26°', 'weatherCode': 0},
    {'time': '7 AM', 'temp': '25°', 'weatherCode': 0},
    {'time': '8 AM', 'temp': '25°', 'weatherCode': 0},
    {'time': '9 AM', 'temp': '24°', 'weatherCode': 0},
  ];
  Future<void> _fetchWeatherFor(String city) async {
    setState(() => isLoading = true);
    final data = await _weatherService.getWeatherForCity(city);
    if (data != null) {
      setState(() {
        currentCity = data['cityName'];
        currentTemp = data['temperature'];
        currentFeelsLike = data['feelsLike'];
        uiData = WeatherMapper.getWeatherData(data['weatherCode']);
        currentHourlyForecasts = List<Map<String, dynamic>>.from(data['hourlyForecasts']); 
      });
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('City not found. Try again!')),
        );
      }
    }
    setState(() => isLoading = false);
  }
  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Search City'),
          content: TextField(
            controller: _searchController,
            decoration: const InputDecoration(hintText: 'Enter city name'),
            onSubmitted: (value) {
              Navigator.pop(context);
              if (value.isNotEmpty) _fetchWeatherFor(value);
              _searchController.clear();
            },
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                if (_searchController.text.isNotEmpty) {
                  _fetchWeatherFor(_searchController.text);
                  _searchController.clear();
                }
              },
              child: const Text('Search'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          WeatherScreen(
            bgImagePath: uiData.bgImagePath,
            iconPath: uiData.iconPath,
            temperature: currentTemp,
            feelsLikeTemp: currentFeelsLike,
            conditionName: uiData.conditionName,
            cityName: currentCity,
            textColor: uiData.textColor,
            cardColor: uiData.cardColor,
            hourlyForecasts: currentHourlyForecasts, 
          ),
          Positioned(
            top: 60,
            right: 30,
            child: IconButton(
              icon: const Icon(Icons.search, color: Colors.white, size: 30),
              onPressed: _showSearchDialog,
            ),
          ),
          if (isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}