// lib/features/id_verification/bindings/check_quality_binding.dart
import 'package:get/get.dart';
import '../presentation/controllers/check_quality_controller.dart';

class CheckQualityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CheckQualityController>(() => CheckQualityController());
  }
}
