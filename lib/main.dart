import 'package:flutter/material.dart';

import 'navigation/main_navigation.dart';
import 'state/ulam_state.dart';
import 'theme/app_theme.dart';
import 'widgets/phone_frame.dart';

void main() {
  runApp(const UlamPickerApp());
}

class UlamPickerApp extends StatefulWidget {
  const UlamPickerApp({super.key});

  @override
  State<UlamPickerApp> createState() => _UlamPickerAppState();
}

class _UlamPickerAppState extends State<UlamPickerApp> {
  final UlamState _state = UlamState();

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The scope sits above MaterialApp so pushed routes can reach it too.
    return UlamScope(
      notifier: _state,
      child: MaterialApp(
        title: 'Ulam Picker',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: ThemeMode.system,
        // On a wide browser window, show the app inside a phone frame.
        builder: (context, child) => PhoneFrame(child: child!),
        home: const MainNavigation(),
      ),
    );
  }
}
