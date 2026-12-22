import 'package:flutter/material.dart';

void main() => runApp(const StuGuardApp());

class StuGuardApp extends StatelessWidget {
  const StuGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'STU-GUARD',
      theme: ThemeData(colorSchemeSeed: const Color(0xFFF05A3F), useMaterial3: true),
      home: const SafetyHomePage(),
    );
  }
}

class SafetyHomePage extends StatelessWidget {
  const SafetyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('STU-GUARD')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.shield_outlined, size: 72),
              SizedBox(height: 16),
              Text('Student Safety Companion', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Prototype UI — device pairing, authenticated alerts and location features are not implemented yet.', textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
