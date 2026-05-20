import 'package:flutter/material.dart';
import 'package:everex_native_camera_sounds/everex_native_camera_sounds.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Plugin example app'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: EverexNativeCameraSounds.play,
                child: const Text('Play shutter'),
              ),
              ElevatedButton(
                onPressed: EverexNativeCameraSounds.startRecord,
                child: const Text('Start record'),
              ),
              ElevatedButton(
                onPressed: EverexNativeCameraSounds.endRecord,
                child: const Text('End record'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
