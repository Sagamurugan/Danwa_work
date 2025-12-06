import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vibration Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const VibrationExample(),
    );
  }
}

class VibrationExample extends StatefulWidget {
  const VibrationExample({super.key});

  @override
  State<VibrationExample> createState() => _VibrationExampleState();
}

class _VibrationExampleState extends State<VibrationExample> {
  String _status = "Press the button to vibrate";

  Future<void> _vibratePhone() async {
    bool? hasVibrator = await Vibration.hasVibrator();

    if (hasVibrator == true) {
      Vibration.vibrate(duration: 1000); // vibrate for 1 second
      setState(() {
        _status = "Vibrating for 1 second!";
      });
    } else {
      setState(() {
        _status = "Device does not support vibration.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Vibration Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _status,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _vibratePhone,
              icon: const Icon(Icons.vibration),
              label: const Text("Vibrate"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}