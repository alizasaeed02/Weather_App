import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weatherapp/View/reusable/getSnackBar.dart';
import '../services/services.dart';

class ControllerMain extends GetxController {
  var isDark = false.obs;
  var weatherData;
  var forecastData;
  RxDouble latitude = 0.0.obs;
  RxDouble longitude = 0.0.obs;
  var isloaded = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    await getUserLocation();
    await _loadThemeFromPrefs();
    weatherData = getCurrentWeather(latitude.value, longitude.value);
    forecastData = getDaysForeCast(latitude.value, longitude.value);
  }

  // Function to load the theme preference from SharedPreferences
  Future<void> _loadThemeFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    isDark.value = prefs.getBool('isDark') ?? false;
    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
  }

  // Function to save the theme preference to SharedPreferences
  Future<void> _saveThemeToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDark', isDark.value);
  }

  toggleTheme() async {
    isDark.value = !isDark.value;
    Get.changeThemeMode(isDark.value ? ThemeMode.dark : ThemeMode.light);
    await _saveThemeToPrefs();
  }

  Future<void> getUserLocation() async {
    bool isLocationEnabled = await Geolocator.isLocationServiceEnabled();
    if (!isLocationEnabled) {
      getSnackBar('Location is not enabled');
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.deniedForever) {
      getSnackBar('Location permission denied forever');
      return;
    }

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        getSnackBar('Location permission denied');
        return;
      }
    }

    try {
      Position userPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      latitude.value = userPosition.latitude;
      longitude.value = userPosition.longitude;
      isloaded.value = true;
      weatherData = getCurrentWeather(latitude.value, longitude.value);
      forecastData = getDaysForeCast(latitude.value, longitude.value);
    } catch (e) {
      getSnackBar('Unable to get user position. Check your internet connection and location settings.');
    }
  }
}
