import 'package:get/get.dart';

class CheckQualityController extends GetxController {
  late final String idType;
  late final String capturedImagePath;

  @override
  void onInit() {
    super.onInit();

    idType = Get.arguments?['idType'] ??'';
    capturedImagePath = Get.arguments?['imagePath'] ?? '';
  }

  String get title {
    switch (idType) {
      case 'Passport':
        return 'Passport';
      case 'Driver Licence':
        return 'Driver License';
      case 'National ID':
        return 'National ID';
      default:
        return 'Unknown ID';
    }
  }
}
