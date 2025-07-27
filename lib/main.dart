import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/navigation/app_navigation.dart';

void main() {
  runApp(const MackysRiderApp());
}

class MackysRiderApp extends StatelessWidget {
  const MackysRiderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Macky\'s Food Rider',
      theme: AppTheme.lightTheme,
      home: const AppNavigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}
