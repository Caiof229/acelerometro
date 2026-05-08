import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

void main() => runApp(const MaterialApp(home: AccelerometerPage()));

class AccelerometerPage extends StatefulWidget {
  const AccelerometerPage({super.key});

  @override
  State<AccelerometerPage> createState() => _AccelerometerPageState();
}

class _AccelerometerPageState extends State<AccelerometerPage> {
  double x = 0, y = 0, z = 0;
  double lastX = 0, lastY = 0;
  StreamSubscription? _sub;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) {
      _sub = accelerometerEventStream().listen((e) => setState(() {
        x = e.x; y = e.y; z = e.z;
      }));
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MouseRegion(
        onHover: (e) {
          if (kIsWeb) {
            setState(() {
              x = e.position.dx - lastX;
              y = e.position.dy - lastY;
              lastX = e.position.dx;
              lastY = e.position.dy;
            });
          }
        },
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("X: ${x.toStringAsFixed(2)}"),
              Text("Y: ${y.toStringAsFixed(2)}"),
              Text("Z: ${z.toStringAsFixed(2)}"),
            ],
          ),
        ),
      ),
    );
  }
}
