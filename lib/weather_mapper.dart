import 'package:flutter/material.dart';
import 'app_colors.dart';

class WeatherStateData {
  final String conditionName;
  final String bgImagePath;
  final String iconPath;
  final Color textColor;
  final Color cardColor;
  WeatherStateData({
    required this.conditionName,
    required this.bgImagePath,
    required this.iconPath,
    required this.textColor,
    required this.cardColor,
  });
}
class WeatherMapper {
  static WeatherStateData getWeatherData(int code) {
    // 0: Clear sky, 1: Mainly clear, 2: Partly cloudy
    if (code == 0 || code == 1 || code == 2) {
      return WeatherStateData(
        conditionName: 'Sunny',
        bgImagePath: 'assets/images/wheat.png',
        iconPath: 'assets/icons/sun.svg',
        textColor: AppColors.sunnyTextAccent,
        cardColor: AppColors.sunnyCardBg,
      );
    }
    // 3: Overcast, 45/48: Fog
    else if (code == 3 || code == 45 || code == 48) {
      return WeatherStateData(
        conditionName: 'Cloudy',
        bgImagePath: 'assets/images/cloudy1.png',
        iconPath: 'assets/icons/cloud.svg',
        textColor: AppColors.cloudyTextAccent,
        cardColor: AppColors.cloudyCardBg,
      );
    }
    // 71-77, 85-86: Snowfall and snow grains
    else if ((code >= 71 && code <= 77) || (code >= 85 && code <= 86)) {
      return WeatherStateData(
        conditionName: 'Snowy',
        bgImagePath: 'assets/images/snowy1.png',
        iconPath: 'assets/icons/cloud.svg', 
        textColor: AppColors.snowyTextAccent,
        cardColor: AppColors.snowyCardBg,
      );
    }
    // 51-67, 80-82, 95-99: Rain, drizzle, showers, thunderstorms
    else {
      return WeatherStateData(
        conditionName: 'Rainy',
        bgImagePath: 'assets/images/rainy1.png',
        iconPath: 'assets/icons/rain.svg',
        textColor: AppColors.rainyTextAccent,
        cardColor: AppColors.rainyCardBg,
      );
    }
  }
}