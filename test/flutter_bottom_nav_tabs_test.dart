import 'package:flutter/material.dart';
import 'package:flutter_bottom_nav_tabs/src/models/bottom_navigation_item.dart';
import 'package:flutter_bottom_nav_tabs/src/widgets/custom_bottom_navigation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget screen(String text) {
    return Center(child: Text(text));
  }

  group('CustomBottomNavigation', () {
    testWidgets('displays all navigation items', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CustomBottomNavigation(
            items: const [
              BottomNavigationItem(icon: Icons.home, label: 'Home'),
              BottomNavigationItem(icon: Icons.search, label: 'Search'),
              BottomNavigationItem(icon: Icons.person, label: 'Profile'),
            ],
            screens: [
              screen('Home Screen'),
              screen('Search Screen'),
              screen('Profile Screen'),
            ],
          ),
        ),
      );

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Search'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('shows default screen', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CustomBottomNavigation(
            defaultIndex: 1,
            items: const [
              BottomNavigationItem(icon: Icons.home, label: 'Home'),
              BottomNavigationItem(icon: Icons.search, label: 'Search'),
              BottomNavigationItem(icon: Icons.person, label: 'Profile'),
            ],
            screens: [
              screen('Home Screen'),
              screen('Search Screen'),
              screen('Profile Screen'),
            ],
          ),
        ),
      );

      expect(find.text('Search Screen'), findsOneWidget);
    });

    testWidgets('switches screen when item is tapped', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CustomBottomNavigation(
            items: const [
              BottomNavigationItem(icon: Icons.home, label: 'Home'),
              BottomNavigationItem(icon: Icons.search, label: 'Search'),
              BottomNavigationItem(icon: Icons.person, label: 'Profile'),
            ],
            screens: [
              screen('Home Screen'),
              screen('Search Screen'),
              screen('Profile Screen'),
            ],
          ),
        ),
      );

      expect(find.text('Home Screen'), findsOneWidget);

      await tester.tap(find.text('Search'));
      await tester.pump();

      expect(find.text('Search Screen'), findsOneWidget);
    });

    testWidgets('calls onItemTap callback', (tester) async {
      int? selectedIndex;

      await tester.pumpWidget(
        MaterialApp(
          home: CustomBottomNavigation(
            items: const [
              BottomNavigationItem(icon: Icons.home, label: 'Home'),
              BottomNavigationItem(icon: Icons.search, label: 'Search'),
            ],
            screens: [screen('Home Screen'), screen('Search Screen')],
            onItemTap: (index) {
              selectedIndex = index;
            },
          ),
        ),
      );

      await tester.tap(find.text('Search'));
      await tester.pump();

      expect(selectedIndex, 1);
    });

    testWidgets('supports hidden labels', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CustomBottomNavigation(
            showSelectedLabel: false,
            showUnselectedLabel: false,
            items: const [
              BottomNavigationItem(icon: Icons.home, label: 'Home'),
              BottomNavigationItem(icon: Icons.search, label: 'Search'),
            ],
            screens: [screen('Home Screen'), screen('Search Screen')],
          ),
        ),
      );

      expect(find.text('Home'), findsNothing);
      expect(find.text('Search'), findsNothing);
    });

    testWidgets('supports two tabs', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CustomBottomNavigation(
            items: const [
              BottomNavigationItem(icon: Icons.home, label: 'Home'),
              BottomNavigationItem(icon: Icons.person, label: 'Profile'),
            ],
            screens: [screen('Home Screen'), screen('Profile Screen')],
          ),
        ),
      );

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    });

    testWidgets('supports six tabs', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: CustomBottomNavigation(
            items: const [
              BottomNavigationItem(icon: Icons.home, label: 'Home'),
              BottomNavigationItem(icon: Icons.search, label: 'Search'),
              BottomNavigationItem(icon: Icons.favorite, label: 'Favorite'),
              BottomNavigationItem(icon: Icons.message, label: 'Messages'),
              BottomNavigationItem(icon: Icons.settings, label: 'Settings'),
              BottomNavigationItem(icon: Icons.person, label: 'Profile'),
            ],
            screens: [
              screen('Home Screen'),
              screen('Search Screen'),
              screen('Favorite Screen'),
              screen('Messages Screen'),
              screen('Settings Screen'),
              screen('Profile Screen'),
            ],
          ),
        ),
      );

      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Profile'), findsOneWidget);
    });
  });

  group('Validation', () {
    test('rejects fewer than two items', () {
      expect(
        () => CustomBottomNavigation(
          items: const [BottomNavigationItem(icon: Icons.home, label: 'Home')],
          screens: [screen('Home')],
        ),
        throwsAssertionError,
      );
    });

    test('rejects more than six items', () {
      expect(
        () => CustomBottomNavigation(
          items: const [
            BottomNavigationItem(icon: Icons.home),
            BottomNavigationItem(icon: Icons.search),
            BottomNavigationItem(icon: Icons.favorite),
            BottomNavigationItem(icon: Icons.message),
            BottomNavigationItem(icon: Icons.settings),
            BottomNavigationItem(icon: Icons.person),
            BottomNavigationItem(icon: Icons.star),
          ],
          screens: [
            screen('1'),
            screen('2'),
            screen('3'),
            screen('4'),
            screen('5'),
            screen('6'),
            screen('7'),
          ],
        ),
        throwsAssertionError,
      );
    });

    test('rejects mismatched item and screen length', () {
      expect(
        () => CustomBottomNavigation(
          items: const [
            BottomNavigationItem(icon: Icons.home),
            BottomNavigationItem(icon: Icons.search),
          ],
          screens: [screen('Home')],
        ),
        throwsAssertionError,
      );
    });

    test('rejects invalid default index', () {
      expect(
        () => CustomBottomNavigation(
          defaultIndex: 2,
          items: const [
            BottomNavigationItem(icon: Icons.home),
            BottomNavigationItem(icon: Icons.search),
          ],
          screens: [screen('Home'), screen('Search')],
        ),
        throwsAssertionError,
      );
    });
  });
}
