import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes.dart';

class SplashPage extends StatefulWidget {
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    // Wait for 2 seconds then go to PermissionPage
    Timer(const Duration(seconds: 2), () {
      Get.offAllNamed(Routes.permission);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: Center(
        child: Text(
          'MY FLYN',
          style: TextStyle(
            fontSize: Get.width * 0.08, // responsive
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
