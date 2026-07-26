import 'package:flutter/material.dart';
import 'package:get_my_car_ai/screens/main_shell_screen.dart';
import 'package:get_my_car_ai/theme/app_theme.dart';

class GetMyCarApp extends StatelessWidget {
  const GetMyCarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Get My Car AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const MainShellScreen(),
    );
  }
}
