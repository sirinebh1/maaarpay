import 'package:get/get.dart';
import 'package:maaar_app/features/auth/presentation/controllers/personal_info_controller.dart';
import '../presentation/controllers/create_password_controller.dart';

class  PersonalInfoBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonalInfoController>(() => PersonalInfoController());
  }
}
