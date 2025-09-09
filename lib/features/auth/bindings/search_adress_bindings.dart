import 'package:get/get.dart';
import 'package:maaar_app/features/auth/presentation/controllers/search_address_controller.dart';

class SearchAdressBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SearchAddressController());
  }
}
