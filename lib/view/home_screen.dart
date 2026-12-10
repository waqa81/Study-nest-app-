import 'package:flutter/material.dart';
import 'package:flutter_application_2/model/session_model.dart';
import 'package:flutter_application_2/model/user_model.dart';
import '../constants/app_colors.dart';
import '../widgets/app_bottom_navigation.dart';
import 'profile_screen.dart';
import './session_screen.dart';

class HomeScreen extends StatefulWidget {
  final User user;

  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  final List<Session> userSessions = [];

  late final List<Widget> screens;

  @override
  void initState() {
    super.initState();
    screens = [
      SessionScreen(user: widget.user, userSessions: userSessions),
      ProfileScreen(user: widget.user, userSessions: userSessions),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: screens[currentIndex],
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
      ),
    );
  }
}
