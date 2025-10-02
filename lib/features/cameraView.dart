import 'package:flutter/material.dart';
import '../core/routes.dart';
import 'dart:convert';

class CameraView extends StatefulWidget {
  const CameraView({super.key});

  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [              

              const SizedBox(height: 15,),
              
            ],
          ),
        ),
      ),
    );
  }
}