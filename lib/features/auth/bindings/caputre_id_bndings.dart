import 'package:get/get.dart';
import '../presentation/controllers/caputre_id_controller.dart';

class CaptureIdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CaptureIdController>(() => CaptureIdController());
  }
}
