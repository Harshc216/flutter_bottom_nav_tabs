import 'package:flutter/material.dart';
import 'package:flutter_bottom_nav_tabs/flutter_bottom_nav_tabs.dart';

void main() {
  runApp(const CustomBottomNavigationExample());
}

class CustomBottomNavigationExample extends StatelessWidget {
  const CustomBottomNavigationExample({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Custom Bottom Navigation',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const NavigationDemo(),
    );
  }
}

class NavigationDemo extends StatelessWidget {
  const NavigationDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomBottomNavigation(
      defaultIndex: 0,

      backgroundColor: Colors.white,
      elevation: 8,

      selectedIconColor: Colors.blue,
      unselectedIconColor: Colors.grey,

      selectedLabelColor: Colors.blue,
      unselectedLabelColor: Colors.grey,

      selectedFontSize: 14,
      unselectedFontSize: 12,

      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: 'Roboto',
      ),

      unselectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.normal,
        fontFamily: 'Roboto',
      ),

      showSelectedLabel: true,
      showUnselectedLabel: true,

      hapticFeedback: true,

      items: const [
        BottomNavigationItem(icon: Icons.home, label: 'Home'),
        BottomNavigationItem(icon: Icons.search, label: 'Search'),
        BottomNavigationItem(icon: Icons.favorite, label: 'Favorites'),
        BottomNavigationItem(icon: Icons.person, label: 'Profile'),
      ],

      screens: const [
        DemoScreen(title: 'Home', icon: Icons.home),
        DemoScreen(title: 'Search', icon: Icons.search),
        DemoScreen(title: 'Favorites', icon: Icons.favorite),
        DemoScreen(title: 'Profile', icon: Icons.person),
      ],

      onItemTap: (index) {
        debugPrint('Selected tab: $index');
      },
    );
  }
}

class DemoScreen extends StatelessWidget {
  final String title;
  final IconData icon;

  const DemoScreen({super.key, required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: Colors.blue),
            const SizedBox(height: 16),
            Text(
              '$title Screen',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
