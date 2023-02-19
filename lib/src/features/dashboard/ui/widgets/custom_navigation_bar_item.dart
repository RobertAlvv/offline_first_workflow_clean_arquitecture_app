import 'package:flutter/material.dart';

class CustomNavigationBarItem extends BottomNavigationBarItem {
  CustomNavigationBarItem(
    IconData iconData,
    String title,
  ) : super(
          icon: Column(
            children: [
              Icon(iconData),
              Text(title),
            ],
          ),
        );
}
