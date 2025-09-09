import 'package:get/get.dart';

class GetVerifiedController extends GetxController {
  RxString selectedId = ''.obs;

  void selectId(String idType) {
    selectedId.value = idType;
  }

  bool isSelected(String idType) => selectedId.value == idType;
}
