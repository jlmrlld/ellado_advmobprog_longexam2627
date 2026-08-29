import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../screens/newsfeed_screen.dart';
import '../screens/notification_screen.dart';
import '../screens/profile_screen.dart';
import '../widgets/custom_font.dart';

class HomeScreen extends StatefulWidget {
  final String username;

  const HomeScreen({
    super.key,
    this.username = '',
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //stores the index of the current selected page
  int _selectedIndex = 0;

  //controls the page view
  final PageController _pageController = PageController();

  //titles displayed in the AppBar depending on the selected page
  final List<String> _titles = [
    'Home',
    'Notifications',
    'Profile',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: FB_SECONDARY,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          //removes the default back button in the homescreen
          automaticallyImplyLeading: false,
          elevation: 2,
          title: CustomFont(
            text: _titles[_selectedIndex],
            fontSize: ScreenUtil().setSp(25),
            color: Colors.white,
            fontFamily: 'Klavika',
          ),

          //settings button
          actions: [
            IconButton(
              icon: Icon(
                Icons.settings, 
                color: Colors.white, 
                size: 24.sp,
              ),
              onPressed: () => Navigator.pushNamed(context, '/settings'),
            )
          ],
        ),

        body: PageView(
          controller: _pageController,
          onPageChanged: (page) {
            //updates the selected button navigation icon
            setState(() {
              _selectedIndex = page;
            });
          },
          children: const <Widget>[
            NewsFeedScreen(),
            NotificationScreen(),
            ProfileScreen(),
          ],
        ),

        bottomNavigationBar: BottomNavigationBar(
          showSelectedLabels: false,
          showUnselectedLabels: false,
          onTap: _onTappedBar,
          currentIndex: _selectedIndex,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          selectedItemColor: FB_PRIMARY,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });

    _pageController.jumpToPage(value);
  }
}