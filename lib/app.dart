import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/scanner/presentation/scanner_screen.dart';
import 'features/welcome/presentation/welcome_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lao Phap',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const PrototypeController(),
    );
  }
}

class PrototypeController extends StatefulWidget {
  const PrototypeController({super.key});

  @override
  State<PrototypeController> createState() => _PrototypeControllerState();
}

class _PrototypeControllerState extends State<PrototypeController> {
  bool _isScanning = false;
  bool _hasResult = false;

  void _openScanner() => setState(() => _isScanning = true);

  void _closeScanner() => setState(() => _isScanning = false);

  void _toggleScanResult() => setState(() => _hasResult = !_hasResult);

  @override
  Widget build(BuildContext context) {
    if (_isScanning) {
      return ScannerScreen(
        hasResult: _hasResult,
        onClose: _closeScanner,
        onScan: _toggleScanResult,
      );
    }

    return WelcomeScreen(onStart: _openScanner);
  }
}
