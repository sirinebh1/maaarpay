import 'package:get/get.dart';

class PersonalInfoController extends GetxController {

  var selectedAddress = ''.obs;
  final aptNumber = ''.obs;

  void updateAddress(String address) {
    selectedAddress.value = address;
  }
}
