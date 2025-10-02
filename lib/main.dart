import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:teste_camera_flutter/app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

late List<CameraDescription> cameras;

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  cameras = await availableCameras();

  runApp(const MyApp());
}

