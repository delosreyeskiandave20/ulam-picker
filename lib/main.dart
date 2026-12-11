import 'package:flutter/material.dart';

import 'navigation/main_navigation.dart';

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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}
