import 'package:flutter/material.dart';
import 'package:flutter_application_2/constants/app_colors.dart';
import 'package:flutter_application_2/model/user_model.dart';
import 'package:flutter_application_2/utils/user_utils.dart';
import 'package:flutter_application_2/view/home_screen.dart';
import 'package:flutter_application_2/view/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<String?> checkUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final String? userInMemory = prefs.getString('user');

    if (userInMemory != null) {
      return userInMemory;
    }

    return null;
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () async {
      if (!mounted) return;
      final String? userEmail = await checkUser();
      if (!mounted) return;
      if (userEmail != null) {
        final User? user = findUser(email: userEmail);
        if (user != null) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => HomeScreen(
                user: user,
              ),
            ),
          );
          return;
        }
      }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Text(
          'StudyNest',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
