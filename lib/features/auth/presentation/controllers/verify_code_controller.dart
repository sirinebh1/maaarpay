import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../app/routes/app_routes.dart';

class VerifyCodeController extends GetxController {
  final List<TextEditingController> controllers =
  List.generate(6, (_) => TextEditingController());
  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

  void updateCode(int index, String value) {
    if (value.length == 1 && index < 5) {
     focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }
  void verifyCode() {
    final code = controllers.map((c) => c.text).join();
    print('Entered OTP Code: $code');

    Get.toNamed(AppRoutes.createPassword);
  }


}