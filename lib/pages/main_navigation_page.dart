import 'package:flutter/material.dart';
import 'package:uts_mola/pages/dashboard_page.dart';
import 'package:uts_mola/pages/profile_page.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    DashboardPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Color(0xFFE6EEEE), width: 1),
          ),
        ),
        child: NavigationBar(
          height: 68,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFCFFAFD),
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: Color(0xFF4A5D62)),
              selectedIcon: Icon(Icons.home_rounded, color: Color(0xFF0A323A)),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline_rounded, color: Color(0xFF4A5D62)),
              selectedIcon: Icon(Icons.person_rounded, color: Color(0xFF0A323A)),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
