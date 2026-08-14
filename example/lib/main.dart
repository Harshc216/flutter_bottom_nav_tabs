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
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
        ),
      ),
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
      elevation: 10,
      selectedIconColor: const Color(0xFF6366F1),
      unselectedIconColor: const Color(0xFF94A3B8),
      selectedLabelColor: const Color(0xFF6366F1),
      unselectedLabelColor: const Color(0xFF94A3B8),
      selectedFontSize: 13,
      unselectedFontSize: 12,
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.bold,
      ),
      showSelectedLabel: true,
      showUnselectedLabel: true,
      hapticFeedback: true,
      items: const [
        BottomNavigationItem(icon: Icons.home_rounded, label: 'Home'),
        BottomNavigationItem(icon: Icons.search_rounded, label: 'Search'),
        BottomNavigationItem(icon: Icons.favorite_rounded, label: 'Favorites'),
        BottomNavigationItem(icon: Icons.person_rounded, label: 'Profile'),
      ],
      screens: const [
        DemoScreen(title: 'Home', icon: Icons.home_rounded, color: Color(0xFF6366F1)),
        DemoScreen(title: 'Search', icon: Icons.search_rounded, color: Color(0xFF0EA5E9)),
        DemoScreen(title: 'Favorites', icon: Icons.favorite_rounded, color: Color(0xFFEC4899)),
        DemoScreen(title: 'Profile', icon: Icons.person_rounded, color: Color(0xFF10B981)),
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
  final Color color;

  const DemoScreen({
    super.key,
    required this.title,
    required this.icon,
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.12),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 60, color: color),
                ),
                const SizedBox(height: 20),
                Text(
                  '$title Screen',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Smooth tab navigation widget',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
