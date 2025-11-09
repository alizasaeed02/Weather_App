import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weatherapp/View/reusable/themes.dart';
import 'Controller/controllerMain.dart';
import 'View/screens/UIMain.dart';
import 'View/screens/sevenDays.dart';
import 'View/screens/startScreen.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});
  ControllerMain controllerMain = Get.put(ControllerMain());

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: CustomThemes.lightTheme,
      darkTheme: CustomThemes.darkTheme,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      title: 'Weather App',
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => StartScreen()),
       // GetPage(name: '/uimain', page: () => UIMain()),
       // GetPage(name: '/sevendays', page: () => SevenDayScreen()),

      ],
    );
  }
}
