import 'package:flutter/material.dart';

class ContentView {
  ContentView({required this.tab, required this.content});

  final BottomNavigationBarItem tab;
  final Widget content;
}
