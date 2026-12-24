import 'package:flutter/material.dart';
import 'log_sign_in/link_device_screen.dart';

/// Standalone preview entrypoint for the child profile setup flow
/// (`LinkDeviceScreen` -> QR / PIN -> Welcome -> Avatar -> Assessment Intro).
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
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LinkDeviceScreen(),
    );
  }
}
