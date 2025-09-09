import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreatePasswordController extends GetxController {
  final passwordController = TextEditingController();
  final newPasswordController = TextEditingController();

  var password = ''.obs;

  @override
  void onInit() {
    super.onInit();
    passwordController.addListener(() {
      password.value = passwordController.text;
    });
  }

  @override
  void onClose() {
    passwordController.dispose();
    newPasswordController.dispose();
    super.onClose();
  }

  bool hasMinLength(String input) => input.length >= 8;
  bool hasUppercase(String input) => input.contains(RegExp(r'[A-Z]'));
  bool hasLowercase(String input) => input.contains(RegExp(r'[a-z]'));
  bool hasDigit(String input) => input.contains(RegExp(r'\d'));
  bool hasSpecialChar(String input) => input.contains(RegExp(r'[!@#\$%^&*]'));

  Color getRuleColor(bool Function(String) rule, String value) {
    if (value.isEmpty) return Colors.grey;
    return rule(value) ? Colors.green : Colors.red;
  }

}
