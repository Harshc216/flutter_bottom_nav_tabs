import 'package:flutter/material.dart';

import '../models/bottom_navigation_item.dart';
import '../models/nav_bar_style.dart';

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

  final NavBarStyle navBarStyle;
  final bool isFloating;
  final double borderRadius;
  final Duration animationDuration;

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
    this.navBarStyle = NavBarStyle.floatingPill,
    this.isFloating = true,
    this.borderRadius = 24.0,
    this.animationDuration = const Duration(milliseconds: 300),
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

  Widget _buildItem({
    required int index,
    required BottomNavigationItem item,
    required bool isSelected,
    required Color activeIconColor,
    required Color inactiveIconColor,
    required Color activeLabelColor,
    required Color inactiveLabelColor,
    required bool showLabel,
  }) {
    switch (widget.navBarStyle) {
      case NavBarStyle.expandingChip:
        return AnimatedContainer(
          duration: widget.animationDuration,
          curve: Curves.easeInOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? activeIconColor.withOpacity(0.16)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  scale: isSelected ? 1.1 : 1.0,
                  duration: widget.animationDuration,
                  child: Icon(
                    item.icon,
                    color: isSelected ? activeIconColor : inactiveIconColor,
                    size: 22,
                  ),
                ),
                if (showLabel && item.label != null && item.label!.isNotEmpty) ...[
                  const SizedBox(width: 6),
                  AnimatedDefaultTextStyle(
                    duration: widget.animationDuration,
                    style: (isSelected
                            ? (widget.selectedLabelStyle ??
                                TextStyle(
                                  fontSize: widget.selectedFontSize,
                                  fontWeight: FontWeight.bold,
                                ))
                            : (widget.unselectedLabelStyle ??
                                TextStyle(
                                  fontSize: widget.unselectedFontSize,
                                  fontWeight: FontWeight.normal,
                                )))
                        .copyWith(
                      color: isSelected ? activeLabelColor : inactiveLabelColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                    child: Text(item.label!),
                  ),
                ],
              ],
            ),
          ),
        );

      case NavBarStyle.glowingGlass:
        return AnimatedContainer(
          duration: widget.animationDuration,
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
          decoration: BoxDecoration(
            color: isSelected
                ? activeIconColor.withOpacity(0.2)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: activeIconColor.withOpacity(0.35),
                      blurRadius: 12,
                      spreadRadius: 1,
                    ),
                  ]
                : [],
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  scale: isSelected ? 1.15 : 1.0,
                  duration: widget.animationDuration,
                  curve: Curves.easeOutBack,
                  child: Icon(
                    item.icon,
                    color: isSelected ? activeIconColor : inactiveIconColor,
                    size: isSelected ? 24 : 22,
                  ),
                ),
                if (showLabel && item.label != null && item.label!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  AnimatedDefaultTextStyle(
                    duration: widget.animationDuration,
                    style: (isSelected
                            ? (widget.selectedLabelStyle ??
                                TextStyle(
                                  fontSize: widget.selectedFontSize,
                                  fontWeight: FontWeight.bold,
                                ))
                            : (widget.unselectedLabelStyle ??
                                TextStyle(
                                  fontSize: widget.unselectedFontSize,
                                  fontWeight: FontWeight.normal,
                                )))
                        .copyWith(
                      color: isSelected ? activeLabelColor : inactiveLabelColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                    child: Text(item.label!),
                  ),
                ],
              ],
            ),
          ),
        );

      case NavBarStyle.minimalBar:
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedScale(
                  scale: isSelected ? 1.12 : 1.0,
                  duration: widget.animationDuration,
                  child: Icon(
                    item.icon,
                    color: isSelected ? activeIconColor : inactiveIconColor,
                    size: 22,
                  ),
                ),
                if (showLabel && item.label != null && item.label!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  AnimatedDefaultTextStyle(
                    duration: widget.animationDuration,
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
                      color: isSelected ? activeLabelColor : inactiveLabelColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                    child: Text(item.label!),
                  ),
                ],
                const SizedBox(height: 2),
                AnimatedContainer(
                  duration: widget.animationDuration,
                  height: 3,
                  width: isSelected ? 16 : 0,
                  decoration: BoxDecoration(
                    color: isSelected ? activeIconColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        );

      case NavBarStyle.floatingPill:
      default:
        return AnimatedContainer(
          duration: widget.animationDuration,
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
          decoration: BoxDecoration(
            color: isSelected
                ? activeIconColor.withOpacity(0.14)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(widget.borderRadius - 8),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: widget.animationDuration,
                  height: 3,
                  width: isSelected ? 14 : 0,
                  margin: const EdgeInsets.only(bottom: 2),
                  decoration: BoxDecoration(
                    color: isSelected ? activeIconColor : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                AnimatedScale(
                  scale: isSelected ? 1.12 : 1.0,
                  duration: widget.animationDuration,
                  curve: Curves.easeOutBack,
                  child: Icon(
                    item.icon,
                    color: isSelected ? activeIconColor : inactiveIconColor,
                    size: isSelected ? 24 : 22,
                  ),
                ),
                if (showLabel && item.label != null && item.label!.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  AnimatedDefaultTextStyle(
                    duration: widget.animationDuration,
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
                      color: isSelected ? activeLabelColor : inactiveLabelColor,
                    ),
                    overflow: TextOverflow.ellipsis,
                    child: Text(item.label!),
                  ),
                ],
              ],
            ),
          ),
        );
    }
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
    final isFloating = widget.isFloating &&
        widget.navBarStyle != NavBarStyle.minimalBar;

    return Scaffold(
      body: AnimatedSwitcher(
        duration: widget.animationDuration,
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
        child: KeyedSubtree(
          key: ValueKey<int>(_currentIndex),
          child: widget.screens[_currentIndex],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: isFloating
              ? const EdgeInsets.only(left: 16, right: 16, bottom: 12, top: 4)
              : EdgeInsets.zero,
          child: Container(
            height: 72,
            decoration: BoxDecoration(
              color: navBgColor,
              borderRadius: isFloating
                  ? BorderRadius.circular(widget.borderRadius)
                  : BorderRadius.vertical(
                      top: Radius.circular(widget.borderRadius)),
              boxShadow: [
                if (navElevation > 0) ...[
                  BoxShadow(
                    color: activeIconColor.withOpacity(0.12),
                    blurRadius: navElevation * 2.0,
                    spreadRadius: 1,
                    offset: const Offset(0, 6),
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: navElevation,
                    offset: const Offset(0, 2),
                  ),
                ],
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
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
                      borderRadius:
                          BorderRadius.circular(widget.borderRadius - 4),
                      child: _buildItem(
                        index: index,
                        item: item,
                        isSelected: isSelected,
                        activeIconColor: activeIconColor,
                        inactiveIconColor: inactiveIconColor,
                        activeLabelColor: activeLabelColor,
                        inactiveLabelColor: inactiveLabelColor,
                        showLabel: showLabel,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

