import 'package:get/get.dart';

class VerifyIdentityController extends GetxController {
  var isVerified = false.obs;
  var isGovernmentIdVerified = false.obs;

  void verifyGovernmentId() {
    isGovernmentIdVerified.value = true;
  }
}
