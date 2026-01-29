import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:forth_worth/resource/shared_preferences.dart';
import 'package:forth_worth/ui/splashScreen/splash_screen.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Prefs.init();


  runApp(const MyApp(),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFB50082),          // 🔥 Primary color
        statusBarIconBrightness: Brightness.light,   // 🔥 White icons
        systemNavigationBarColor: Color(0xFFB50082),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: GetMaterialApp(
        title: 'VISIT FOR WORTH',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.light,
        theme: ThemeData(
          pageTransitionsTheme: const PageTransitionsTheme(builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          }),
          fontFamily: 'Poppins',
          primarySwatch: Colors.teal,

          // AppBarTheme (optional – does NOT control status bar anymore)
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
