import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:ui';
import 'app_colors.dart';
import 'weather_mapper.dart'; 

class WeatherScreen extends StatelessWidget {
  final String bgImagePath;
  final String iconPath;
  final String temperature;
  final String feelsLikeTemp;
  final String conditionName;
  final String cityName;
  final Color textColor;
  final Color cardColor;
  final List<Map<String, dynamic>> hourlyForecasts;
  const WeatherScreen({
    super.key,
    required this.bgImagePath,
    required this.iconPath,
    required this.temperature,
    required this.feelsLikeTemp,
    required this.conditionName,
    required this.cityName,
    required this.textColor,
    required this.cardColor,
    required this.hourlyForecasts,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(bgImagePath, fit: BoxFit.cover),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24.0),
                    decoration: BoxDecoration(
                      color: cardColor.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(35),
                    ),
                    child: Column(
                      children: [
                        Text('Today ∨', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: textColor)),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(iconPath, height: 50, colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn)),
                            const SizedBox(width: 12),
                            Text('$temperature°', style: TextStyle(fontSize: 72, fontWeight: FontWeight.bold, color: textColor)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '$conditionName\n$cityName\n21 Oct 2019',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13, color: textColor, height: 1.5),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Feels like $feelsLikeTemp  |  Sunset 18:20',
                          style: TextStyle(fontSize: 12, color: textColor, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(35),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 20.0),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(35),
                          border: Border.all(color: Colors.white.withOpacity(0.2), width: 1.5),
                          gradient: RadialGradient(
                            colors: [
                              Colors.white.withOpacity(0.25),
                              Colors.white.withOpacity(0.05),
                            ],
                            radius: 2.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildHourlyItemFromData(0),
                                _buildHourlyItemFromData(1),
                                _buildHourlyItemFromData(2),
                                _buildHourlyItemFromData(3),
                                _buildHourlyItemFromData(4),
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 12.0),
                              child: Divider(color: Colors.white38, thickness: 1),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildHourlyItemFromData(5),
                                _buildHourlyItemFromData(6),
                                _buildHourlyItemFromData(7),
                                _buildHourlyItemFromData(8),
                                _buildHourlyItemFromData(9),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Random Text\nImprove him believe opinion offered met and\nend cheered forbade. Friendly as stronger\nspeedily by recurred. Son interest wandered\nsir addition end say. Manners beloved affixed\npicture men ask.',
                      style: TextStyle(color: AppColors.white, fontSize: 11, height: 1.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildHourlyItemFromData(int index) {
    if (index >= hourlyForecasts.length) {
      return const SizedBox(width: 45, height: 50);
    }
    final data = hourlyForecasts[index];
    final calculatedUi = WeatherMapper.getWeatherData(data['weatherCode']);
    return Column(
      children: [
        Text(
          data['time'], 
          style: const TextStyle(color: AppColors.white, fontSize: 12, fontWeight: FontWeight.w500)
        ),
        const SizedBox(height: 6),
        SvgPicture.asset(
          calculatedUi.iconPath, 
          height: 16, 
          colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn)
        ),
        const SizedBox(height: 6),
        Text(
          data['temp'], 
          style: const TextStyle(color: AppColors.white, fontSize: 14, fontWeight: FontWeight.bold)
        ),
      ],
    );
  }
}