import 'package:flutter/material.dart';
import 'package:teste_camera_flutter/features/cameraView.dart';

class Routes {
  static const String loginView = '/loginView';
  static const String successView = '/successView';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      loginView: (context) => const CameraView(),
    };
  }
}