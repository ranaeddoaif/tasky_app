import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:tasky_app/features/home/ui/view/task_details_screen.dart';
import 'package:tasky_app/features/onboarding/view/ui/onboarding_screen.dart';
import 'features/auth/ui/view/login_screen.dart';
import 'features/auth/ui/view/register_screen.dart';
import 'features/home/ui/view/home_screen.dart';
import 'features/home/ui/view/splash_screen.dart';
import 'firebase_options.dart';

void main() async {
 WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const TaskyApp());
}

class TaskyApp extends StatelessWidget {
  const TaskyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (context) => SplashScreen(),
        OnboardingScreen.routeName: (context) => OnboardingScreen(),
        LoginScreen.routeName: (context) => LoginScreen(),
        RegisterScreen.routeName: (context) => RegisterScreen(),
        HomeScreen.routeName: (context) => HomeScreen(),
        TaskDetailsScreen.routeName: (context) => TaskDetailsScreen(),
      },
    );
  }
}
