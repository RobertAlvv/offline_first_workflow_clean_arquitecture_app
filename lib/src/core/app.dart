import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flex_color_scheme/flex_color_scheme.dart';

import 'package:utils_material/utils_material.dart';

import '../common/themes/theme/theme.dart';
import '../features/dashboard/ui/screens/dashboard_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      navigatorKey: UtilsMaterialNav.navigatorKey,
      scaffoldMessengerKey: UtilsMaterialMessenger.messengerKey,
      theme: CustomTheme.light,
      darkTheme: CustomTheme.dark,
      home: const DashboardScreen(),
    );
  }
}
