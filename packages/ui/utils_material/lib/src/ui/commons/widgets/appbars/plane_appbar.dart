import 'package:flutter/material.dart';

class PlaneAppBar extends AppBar {
  PlaneAppBar({
    required Widget title,
    Color? backgroundColor,
    List<Widget>? actions,
    super.key,
  }) : super(
          elevation: 5,
          centerTitle: true,
          backgroundColor: backgroundColor,
          title: title,
          actions: actions,
        );
}
