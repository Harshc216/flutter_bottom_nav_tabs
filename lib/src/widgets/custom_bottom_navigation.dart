import 'package:flutter/material.dart';

import '../models/bottom_navigation_item.dart';

class CustomBottomNavigation extends StatefulWidget {
  final List<BottomNavigationItem> items;
  final List<Widget> screens;

  final int defaultIndex;

  final Color? backgroundColor;
  final double? elevation;

  final Color? selectedIconColor;
  final Color? unselectedIconColor;

  final Color? selectedLabelColor;
  final Color? unselectedLabelColor;

  final double selectedFontSize;
  final double unselectedFontSize;

  final TextStyle? selectedLabelStyle;
  final TextStyle? unselectedLabelStyle;

  final bool showSelectedLabel;
  final bool showUnselectedLabel;

  final bool hapticFeedback;
  final ValueChanged<int>? onItemTap;

  const CustomBottomNavigation({
    super.key,
    required this.items,
    required this.screens,
    this.defaultIndex = 0,
    this.backgroundColor,
    this.elevation,
    this.selectedIconColor,
    this.unselectedIconColor,
    this.selectedLabelColor,
    this.unselectedLabelColor,
    this.selectedFontSize = 14,
    this.unselectedFontSize = 12,
    this.selectedLabelStyle,
    this.unselectedLabelStyle,
    this.showSelectedLabel = true,
    this.showUnselectedLabel = true,
    this.hapticFeedback = true,
    this.onItemTap,
  })
      : assert(
  items.length >= 2 && items.length <= 6,
  'CustomBottomNavigation requires 2 to 6 items.',
  ),
        assert(
        items.length == screens.length,
        'Items and screens must have the same length.',
        ),
        assert(
        defaultIndex >= 0,
        'defaultIndex cannot be negative.',
        ),
        assert(
        defaultIndex < items.length,
        'defaultIndex must be less than the number of items.',
        );

  @override
  State<CustomBottomNavigation> createState() =>
      _CustomBottomNavigationState();
}

class _CustomBottomNavigationState extends State<CustomBottomNavigation> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.defaultIndex;
  }

  void _onItemTap(int index) {
    if (widget.hapticFeedback) {
      Feedback.forTap(context);
    }

    setState(() {
      _currentIndex = index;
    });

    widget.onItemTap?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: widget.screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: widget.backgroundColor,
        elevation: widget.elevation,
        selectedItemColor: widget.selectedIconColor,
        unselectedItemColor: widget.unselectedIconColor,
        selectedFontSize: widget.selectedFontSize,
        unselectedFontSize: widget.unselectedFontSize,
        selectedLabelStyle: widget.selectedLabelStyle?.copyWith(
          color: widget.selectedLabelColor,
          fontSize: widget.selectedFontSize,
        ),
        unselectedLabelStyle:
        widget.unselectedLabelStyle?.copyWith(
          color: widget.unselectedLabelColor,
          fontSize: widget.unselectedFontSize,
        ),
        showSelectedLabels: widget.showSelectedLabel,
        showUnselectedLabels: widget.showUnselectedLabel,
        items: widget.items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          final isSelected = index == _currentIndex;
          final showLabel = isSelected
              ? widget.showSelectedLabel
              : widget.showUnselectedLabel;
          return BottomNavigationBarItem(
            icon: Icon(item.icon),
            label: showLabel ? (item.label ?? '') : '',
          );
        }).toList(),
      ),
    );
  }
}