import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:firebase_performance/firebase_performance.dart';
import 'package:teste_camera_flutter/main.dart';

class CameraView extends StatefulWidget {
  const CameraView({Key? key}) : super(key: key);

  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> {
  CameraController? _controller;
  bool cameraActive = false;
  late int startTime;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> startCamera() async {
    startTime = DateTime.now().millisecondsSinceEpoch;

    final camera = cameras.firstWhere(
      (c) => c.lensDirection == CameraLensDirection.back,
    );

    _controller = CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    await _controller!.initialize();

    final elapsed = DateTime.now().millisecondsSinceEpoch - startTime;
    print("Tempo de abertura: $elapsed ms");

    final trace = FirebasePerformance.instance.newTrace("camera_open_time");
    await trace.start();
    trace.setMetric("time_ms", elapsed);
    await trace.stop();

    setState(() {
      cameraActive = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: cameraActive && _controller != null && _controller!.value.isInitialized
          ? CameraPreview(_controller!)
          : Center(
              child: ElevatedButton(
                onPressed: () => startCamera(),
                child: const Text("Abrir câmera"),
              ),
            ),
    );
  }
}