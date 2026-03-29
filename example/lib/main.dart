import 'package:flutter/material.dart';
import 'package:iot_torch_plugin/iot_torch_plugin.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isTorchOn = false;

  Future<void> _toggleTorch() async {
    final isOn = await IotTorchPlugin.toggleTorch();
    if (!mounted) return;

    setState(() {
      _isTorchOn = isOn;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Torch plugin example')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Torch is: ${_isTorchOn ? 'ON' : 'OFF'}'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _toggleTorch,
                child: const Text('Toggle torch'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
