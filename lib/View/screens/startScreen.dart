import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:weatherapp/Controller/controllerMain.dart';
import 'package:weatherapp/View/screens/UIMain.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StartScreen extends StatelessWidget {
  ControllerMain controllerMain = Get.find<ControllerMain>();

  var formatedDate = DateFormat.yMMMMd().add_jm().format(DateTime.now());

  // Function to toggle the theme using SharedPreferences
  void toggleTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isDark = prefs.getBool('isDark') ?? false;
    prefs.setBool('isDark', !isDark);

    // Notify the ControllerMain and update the theme
    controllerMain.toggleTheme();

    // Rebuild the widget to reflect the new theme
    Get.forceAppUpdate();
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            '$formatedDate',
            style: TextStyle(color: theme.primaryColor),
          ),
          actions: [
            Obx(() => IconButton(
              onPressed: toggleTheme,
              icon: Icon(
                controllerMain.isDark.value
                    ? Icons.light_mode
                    : Icons.dark_mode,
                color: theme.iconTheme.color,
              ),
            )),
            SizedBox(
              width: 10,
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.more_vert, color: theme.iconTheme.color)),
            SizedBox(
              width: 10,
            )
          ],
        ),
        backgroundColor: theme.scaffoldBackgroundColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 150,
                        height: 150,
                        child: Image.asset(
                          'assets/images/09d.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 30,),
                    Text(
                      'Let\'s Explore our Sky',
                      style: TextStyle(
                        fontSize: 40,
                        color: theme.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 30,),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        width: 150,
                        height: 150,
                        child: Image.asset(
                          'assets/images/09n.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 30,),

                    Container(
                      width: 230,
                      height: 65,
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(UIMain(),
                            transition: Transition.rightToLeftWithFade,
                            duration: Duration(milliseconds: 500),
                          );
                        },
                        style: ButtonStyle(
                          side: MaterialStateProperty.all(BorderSide(
                            color: Colors.black,
                            width: 2,
                          )),
                          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          elevation: MaterialStateProperty.all(5),
                          backgroundColor: MaterialStateProperty.all<Color>(
                            Theme.of(context).elevatedButtonTheme.style?.backgroundColor?.resolve({}) ?? Colors.redAccent,
                          ),
                        ),
                        child: Text(
                          'Get Started',
                          style: TextStyle(
                            color: theme.primaryColor,
                            fontSize: 28,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
