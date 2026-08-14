# flutter_bottom_nav_tabs

[![Flutter Version](https://img.shields.io/badge/Flutter-%3E%3D1.17.0-blue.svg)](https://flutter.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web%20%7C%20Desktop-orange.svg)](#)

**flutter_bottom_nav_tabs** is a premium, highly customizable, and interactive bottom navigation bar library for Flutter. It features 4 distinct modern animated visual styles (`floatingPill`, `glowingGlass`, `expandingChip`, `minimalBar`), smooth screen cross-fade transitions, overflow protection auto-scaling, custom colors, and seamless tab state management.

---

## 📷 Preview

<p align="center">
  <img src="assets/bottom_nav_tabs.gif" alt="Flutter Bottom Nav Tabs Preview" width="340"/>
</p>

*A premium interactive bottom navigation widget featuring 4 distinct animated styles, smooth screen cross-fade transitions, floating curved corners, active indicator animations, and responsive overflow-safe layouts.*

---

## ✨ Features

- **🎨 4 Premium Animated Visual Styles (`NavBarStyle`)**
  - **`floatingPill`**: Elevated floating bar with top indicator dot, active background highlight, and spring physics icon scaling (`Curves.easeOutBack`).
  - **`glowingGlass`**: Glassmorphism design with soft neon drop-shadow glow around active tabs.
  - **`expandingChip`**: Google Material capsule style where active tab expands horizontally side-by-side.
  - **`minimalBar`**: Ultra-sleek minimal bar with bottom animated line indicator.
- **✨ Smooth Screen Cross-Fade Transitions**
  - Built-in `AnimatedSwitcher` for smooth screen switching transitions instead of harsh abrupt snaps.
- **🛡️ Overflow Protection & Auto-Scaling**
  - Built-in `FittedBox` scaling ensures text labels and icons automatically fit on all device screen sizes and custom font scaling without layout overflow errors.
- **⚙️ High Customizability**
  - Customize background colors, elevation, corner radius (`borderRadius`), floating mode (`isFloating`), active/inactive icon colors, label colors, text styles, label visibility, and haptic feedback.
- **🚀 Flexible Tab Range (2 to 6 Items)**
  - Easily handles 2 to 6 navigation items with built-in runtime length validations.
- **📱 Standalone & Scaffold Ready**
  - Plug-and-play design that works seamlessly with standard Flutter `Scaffold` or standalone layouts.

---

## 📦 Installation

To use this library in your Flutter project, add it to your `pubspec.yaml` dependencies:

```yaml
dependencies:
  flutter:
    sdk: flutter
  # From pub.dev
  flutter_bottom_nav_tabs: ^0.0.1
```

Or reference it directly from a Git repository:

```yaml
dependencies:
  flutter_bottom_nav_tabs:
    git:
      url: https://github.com/your_username/flutter_bottom_nav_tabs.git
      ref: main
```

---

## 🚀 Usage

Import the package in your Dart code:

```dart
import 'package:flutter_bottom_nav_tabs/flutter_bottom_nav_tabs.dart';
```

### 1. Simple Floating Pill Navigation (Default Style)
By default, `CustomBottomNavigation` renders an elevated floating pill bar with spring animations and screen cross-fade transitions.

```dart
CustomBottomNavigation(
  defaultIndex: 0,
  items: const [
    BottomNavigationItem(icon: Icons.home_rounded, label: 'Home'),
    BottomNavigationItem(icon: Icons.search_rounded, label: 'Search'),
    BottomNavigationItem(icon: Icons.favorite_rounded, label: 'Favorites'),
    BottomNavigationItem(icon: Icons.person_rounded, label: 'Profile'),
  ],
  screens: const [
    HomeScreen(),
    SearchScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ],
  onItemTap: (index) {
    debugPrint('Selected tab: $index');
  },
)
```

### 2. Glowing Glassmorphism Style (`NavBarStyle.glowingGlass`)
Give your bottom navigation bar a sleek neon glow and glassmorphism effect.

```dart
CustomBottomNavigation(
  navBarStyle: NavBarStyle.glowingGlass,
  backgroundColor: const Color(0xFF1E293B),
  selectedIconColor: const Color(0xFF6366F1),
  unselectedIconColor: const Color(0xFF94A3B8),
  items: const [
    BottomNavigationItem(icon: Icons.home_rounded, label: 'Home'),
    BottomNavigationItem(icon: Icons.search_rounded, label: 'Search'),
    BottomNavigationItem(icon: Icons.person_rounded, label: 'Profile'),
  ],
  screens: const [
    HomeScreen(),
    SearchScreen(),
    ProfileScreen(),
  ],
)
```

### 3. Expanding Capsule Chip Style (`NavBarStyle.expandingChip`)
Expand the active tab into a horizontal capsule chip displaying icon and text side-by-side.

```dart
CustomBottomNavigation(
  navBarStyle: NavBarStyle.expandingChip,
  selectedIconColor: const Color(0xFF0EA5E9),
  selectedLabelColor: const Color(0xFF0EA5E9),
  borderRadius: 28.0,
  items: const [
    BottomNavigationItem(icon: Icons.home_rounded, label: 'Home'),
    BottomNavigationItem(icon: Icons.explore_rounded, label: 'Explore'),
    BottomNavigationItem(icon: Icons.settings_rounded, label: 'Settings'),
  ],
  screens: const [
    HomeScreen(),
    ExploreScreen(),
    SettingsScreen(),
  ],
)
```

### 4. Minimal Bar Style (`NavBarStyle.minimalBar`)
An ultra-sleek, edge-to-edge bar with a sliding bottom line indicator.

```dart
CustomBottomNavigation(
  navBarStyle: NavBarStyle.minimalBar,
  isFloating: false,
  elevation: 4.0,
  selectedIconColor: const Color(0xFF10B981),
  items: const [
    BottomNavigationItem(icon: Icons.dashboard_rounded, label: 'Dashboard'),
    BottomNavigationItem(icon: Icons.analytics_rounded, label: 'Analytics'),
    BottomNavigationItem(icon: Icons.person_rounded, label: 'Profile'),
  ],
  screens: const [
    DashboardScreen(),
    AnalyticsScreen(),
    ProfileScreen(),
  ],
)
```

---

## 🛠️ API Reference

### `CustomBottomNavigation` Properties:

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `items` | `List<BottomNavigationItem>` | **Required** | List of navigation items (must contain 2 to 6 items). |
| `screens` | `List<Widget>` | **Required** | List of corresponding screen widgets matching `items` length. |
| `defaultIndex` | `int` | `0` | Initial active tab index. |
| `navBarStyle` | `NavBarStyle` | `NavBarStyle.floatingPill` | Visual animation style (`floatingPill`, `glowingGlass`, `expandingChip`, `minimalBar`). |
| `isFloating` | `bool` | `true` | Whether the navigation bar floats with outer padding and rounded corners. |
| `borderRadius` | `double` | `24.0` | Outer container corner radius. |
| `backgroundColor` | `Color?` | `null` | Background color of the navigation bar (defaults to theme canvas color). |
| `elevation` | `double?` | `8.0` | Shadow elevation depth. |
| `selectedIconColor` | `Color?` | `null` | Color of active tab icon (defaults to primary color). |
| `unselectedIconColor` | `Color?` | `null` | Color of inactive tab icons. |
| `selectedLabelColor` | `Color?` | `null` | Text color of active tab label. |
| `unselectedLabelColor` | `Color?` | `null` | Text color of inactive tab labels. |
| `selectedFontSize` | `double` | `14.0` | Font size of selected tab label. |
| `unselectedFontSize` | `double` | `12.0` | Font size of unselected tab label. |
| `selectedLabelStyle` | `TextStyle?` | `null` | Custom text style for selected label. |
| `unselectedLabelStyle` | `TextStyle?` | `null` | Custom text style for unselected labels. |
| `showSelectedLabel` | `bool` | `true` | Whether to show the text label for selected tab. |
| `showUnselectedLabel` | `bool` | `true` | Whether to show text labels for unselected tabs. |
| `hapticFeedback` | `bool` | `true` | Trigger device haptic feedback on tab selection. |
| `animationDuration` | `Duration` | `300ms` | Duration for tab selection and screen cross-fade animations. |
| `onItemTap` | `ValueChanged<int>?` | `null` | Callback function triggered when a tab is selected. |

### `BottomNavigationItem` Properties:

| Property | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `icon` | `IconData` | **Required** | Icon displayed for the navigation item. |
| `label` | `String?` | `null` | Label text displayed for the navigation item. |

---

## 📄 License

```lic
MIT License

Copyright (c) 2026 Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
