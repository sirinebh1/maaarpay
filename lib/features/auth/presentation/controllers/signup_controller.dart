import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/routes/app_routes.dart';

class SignupController extends GetxController {
  final emailController = TextEditingController();

  void updateEmail(String value) {
  }

  void sendOTP() {
    final email = emailController.text.trim();
    if (email.isNotEmpty) {
      print("Sending OTP to $email");

    }
    Get.toNamed(AppRoutes.verifyCode);
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
