import 'package:flutter/material.dart';

class BottomNavigationItem {
  final IconData icon;
  final String? label;

  const BottomNavigationItem({
    required this.icon,
    this.label,
  });
}