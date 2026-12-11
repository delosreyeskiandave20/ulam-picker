import 'package:flutter/material.dart';

import 'navigation/main_navigation.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const UlamPickerApp());
}

class UlamPickerApp extends StatelessWidget {
  const UlamPickerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ulam Picker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const MainNavigation(),
    );
  }
}
