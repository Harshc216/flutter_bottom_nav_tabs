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
  })  : assert(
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
    final theme = Theme.of(context);
    final navBgColor = widget.backgroundColor ?? theme.canvasColor;
    final activeIconColor = widget.selectedIconColor ?? theme.primaryColor;
    final inactiveIconColor =
        widget.unselectedIconColor ?? theme.disabledColor;
    final activeLabelColor = widget.selectedLabelColor ?? activeIconColor;
    final inactiveLabelColor =
        widget.unselectedLabelColor ?? inactiveIconColor;
    final navElevation = widget.elevation ?? 8;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: widget.screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: navBgColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [
            if (navElevation > 0)
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: navElevation * 1.5,
                offset: const Offset(0, -3),
              ),
          ],
        ),
        child: SafeArea(
          child: Container(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: widget.items.asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isSelected = index == _currentIndex;
                final showLabel = isSelected
                    ? widget.showSelectedLabel
                    : widget.showUnselectedLabel;

                return Expanded(
                  child: InkWell(
                    onTap: () => _onItemTap(index),
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? activeIconColor.withOpacity(0.12)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedScale(
                            scale: isSelected ? 1.12 : 1.0,
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                            child: Icon(
                              item.icon,
                              color: isSelected
                                  ? activeIconColor
                                  : inactiveIconColor,
                              size: isSelected ? 24 : 22,
                            ),
                          ),
                          if (showLabel &&
                              item.label != null &&
                              item.label!.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 200),
                              style: (isSelected
                                      ? (widget.selectedLabelStyle ??
                                          TextStyle(
                                            fontSize: widget.selectedFontSize,
                                            fontWeight: FontWeight.w600,
                                          ))
                                      : (widget.unselectedLabelStyle ??
                                          TextStyle(
                                            fontSize: widget.unselectedFontSize,
                                            fontWeight: FontWeight.normal,
                                          )))
                                  .copyWith(
                                color: isSelected
                                    ? activeLabelColor
                                    : inactiveLabelColor,
                              ),
                              overflow: TextOverflow.ellipsis,
                              child: Text(item.label!),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}