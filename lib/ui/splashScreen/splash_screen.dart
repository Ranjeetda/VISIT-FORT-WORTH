import 'dart:async';

import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import '../../resource/image_paths.dart';
import '../tabletHomeScreen/tablet_home_screen.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var splashDuration = 2000;

  @override
  void initState() {
    super.initState();

    startCountdownTimer();
  }

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            // ✅ Full screen background image
            Positioned.fill(
              child: Image.asset(
                ImagePaths.splashScreen, // your bg image path
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<Timer> startCountdownTimer() async {
    final duration = Duration(milliseconds: splashDuration);
    return Timer(duration, navigateToPage);
  }

  Future<void> navigateToPage() async {
    Navigator.pushAndRemoveUntil(
        context,
        PageTransition(
            child: TabletHomeScreen(),
            type: PageTransitionType.fade,
            duration: const Duration(milliseconds: 900),
            reverseDuration: const Duration(milliseconds: 900)),
            (Route<dynamic> route) => false);
  }
}
