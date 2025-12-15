import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:tasky_app/core/constants/assets_constants.dart';
import 'package:tasky_app/features/onboarding/view/ui/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  static const routeName = 'SplashScreen';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if(!mounted) return;
      Navigator.pushReplacementNamed(context, OnboardingScreen.routeName);    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff5F33E1),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeInLeft(
              duration: const Duration(milliseconds: 600),
              child: Image.asset(AssetsConstants.taskIcon),
            ),
            BounceInDown(
              from: 50,
              delay: const Duration(milliseconds: 600),
              duration: const Duration(milliseconds: 2000),
              child: Image.asset(AssetsConstants.yIcon),
            ),
          ],
        ),
      ),
    );
  }
}
