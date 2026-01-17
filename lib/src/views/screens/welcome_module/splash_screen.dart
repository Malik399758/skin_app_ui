import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:skin_app_ui/src/components/app_images/app_images.dart';
import 'package:skin_app_ui/src/components/custom_widget/reuse_text.dart';
import 'package:skin_app_ui/src/views/screens/home_module/upload_image_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Timer(Duration(seconds: 3), () => Get.to(UploadImageScreen()));
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImages.mainImg, height: 250),
            SizedBox(height: 80),
            ReuseText(
              text: 'SkinSafe AI',
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 50),
            SpinKitDancingSquare(color: Colors.black),
          ],
        ),
      ),
    );
  }
}
