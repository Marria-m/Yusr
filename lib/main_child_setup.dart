import 'package:flutter/material.dart';
import 'child_setup/link_device_screen.dart';
import 'styles/app_theme.dart';

/// Standalone preview entrypoint for the child profile setup flow
/// (`LinkDeviceScreen` -> QR / PIN -> Welcome -> Avatar -> Assessment ->
/// Topics -> Complete -> `ChildHomeScreen`).
///
/// Run without modifying `lib/main.dart` or `LoginScreen`:
/// ```powershell
/// flutter run -t lib/main_child_setup.dart -d edge
/// ```
void main() {
  runApp(const ChildSetupPreviewApp());
}

class ChildSetupPreviewApp extends StatelessWidget {
  const ChildSetupPreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: AppTextStyles.childFontFamily),
      home: const LinkDeviceScreen(),
    );
  }
}
