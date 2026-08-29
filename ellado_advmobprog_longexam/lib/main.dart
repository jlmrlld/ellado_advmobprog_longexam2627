import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '/screens/home_screen.dart';
import '/screens/newsfeed_screen.dart';
import '/screens/register_screen.dart';
import '/screens/profile_screen.dart';
import '/screens/splash_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/login_screen.dart';

import 'providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then
  ((_,) async {
    await dotenv.load(fileName: 'assets/.env');
    runApp(const ElladoFacebook());
  });
}

class ElladoFacebook extends StatelessWidget {
  const ElladoFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: ScreenUtilInit(
        designSize: const Size(412, 715),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (build, child) {
          final themeModel = build.watch<ThemeProvider>();
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: themeModel.lightTheme,
            darkTheme: themeModel.darkTheme,
            themeMode: themeModel.isDark ? ThemeMode.dark : ThemeMode.light,
            title: 'Facebook Replication',
            initialRoute: '/splash',
            routes: {
              '/home': (context) => const HomeScreen(),
              '/newsfeed': (context) => const NewsFeedScreen(),
              '/login': (context) => const LoginScreen(),
              '/register': (context) => const RegisterScreen(),
              '/profile': (context) => const ProfileScreen(),
              '/splash': (context) => const SplashScreen(),
              '/settings':(context) => const SettingsScreen(),
            },
          );
        },
      ),
    );
  }
}
