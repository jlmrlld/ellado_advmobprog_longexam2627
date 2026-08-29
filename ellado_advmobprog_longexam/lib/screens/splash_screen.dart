import 'dart:async';
import 'package:ellado_mogprog/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../services/user_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  //user service is used to access saved authentication
  final UserService _userService = UserService();
  @override
  void initState() {
    super.initState();
     //starts checking the user's login status when the screen loads
    _checkAuthentication();
  }

  //checks if the user has an existing logged-in session
  Future<void> _checkAuthentication() async {
    //keeps the splash screen visible for 5 seconds
    await Future.delayed(const Duration(seconds: 5));

    final loggedIn = await _userService.isLoggedIn();

    if (!mounted) return;

    if (loggedIn) {
      final userData = await _userService.getUserData();
      if (!mounted) return;
      //sends the logged-in user to the home screen
      Navigator.pushReplacementNamed(context, '/home', arguments: userData);
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    //gets the current application theme
    final theme = Theme.of(context);
    final ColorScheme = theme.colorScheme;

    return Scaffold(
      //uses the background color of the current theme
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/ownLogoKonnect.png'),
            SizedBox(height: ScreenUtil().setHeight(120)),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(FB_DARK_PRIMARY),
            ),
          ],
        ),
      ),
    );
  }
}
