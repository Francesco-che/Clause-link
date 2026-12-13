import 'package:flutter/material.dart';

import 'screens/home_screen.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const RelativeClauseConnectorApp());
}

/// Root MaterialApp configuration for Relative Clause Connector.
class RelativeClauseConnectorApp extends StatelessWidget {
  const RelativeClauseConnectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Relative Clause Connector',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.havelockBlue,
          primary: AppColors.havelockBlue,
          secondary: AppColors.puertoRico,
          surface: AppColors.cardSurface,
        ),
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const HomeScreen(),
    );
  }
}