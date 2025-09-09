import 'package:get/get.dart';
import '../presentation/controllers/get_verified_controller.dart';

class GetVerifiedBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GetVerifiedController>(() => GetVerifiedController());
  }
}
