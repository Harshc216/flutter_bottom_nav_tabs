import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../lib/main.dart';

void main() {
  testWidgets('Bottom navigation rendering test', (WidgetTester tester) async {
    await tester.pumpWidget(const CustomBottomNavigationExample());

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Home Screen'), findsOneWidget);
  });
}
