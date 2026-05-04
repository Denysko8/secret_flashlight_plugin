import 'package:flutter/material.dart';

import 'package:flutter/services.dart';
import 'package:secret_flashlight_plugin/secret_flashlight_plugin.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _status = 'Flashlight is off';
  bool _isOn = false;

  Future<void> _toggleFlashlight() async {
    try {
      if (_isOn) {
        await SecretFlashlightPlugin.offLight();
      } else {
        await SecretFlashlightPlugin.onLight();
      }

      if (!mounted) return;
      setState(() {
        _isOn = !_isOn;
        _status = _isOn ? 'Flashlight is on' : 'Flashlight is off';
      });
    } on PlatformException catch (error) {
      if (!mounted) return;
      setState(() {
        _status = 'Failed: ${error.code}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Plugin example app')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_status),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _toggleFlashlight,
                child: const Text('Toggle flashlight'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
