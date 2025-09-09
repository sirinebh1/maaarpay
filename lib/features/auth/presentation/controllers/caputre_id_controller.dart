import 'package:get/get.dart';
import 'package:camera/camera.dart';
import 'package:maaar_app/features/auth/presentation/controllers/verify_identity_controller.dart';

class CaptureIdController extends GetxController {
  late CameraController cameraController;
  var isCameraInitialized = false.obs;

  late String idType;
  String title = '';
  String subtitle = '';
  String placeholderImage = '';

  var isCameraVisible = false.obs;

  @override
  void onInit() {
    super.onInit();
    idType = Get.arguments?['idType'] ?? 'National ID';
    _setTexts(idType);
  }

  void _setTexts(String type) {
    switch (type) {
      case 'Passport':

        subtitle = 'Take a photo of the front of your Passport';
        placeholderImage = 'assets/images/passport.jpg';
        break;
      case 'Driver Licence':

        subtitle = 'Take a photo of the front of your Driver Licence';
        placeholderImage = 'assets/images/driver.jpg';
        break;
      default:

        subtitle = 'Take a photo of the front of your ID';
        placeholderImage = 'assets/images/nationalid.png';
    }
  }

  Future<void> showCamera() async {
    isCameraVisible.value = true;
    if (!isCameraInitialized.value) {
      final cameras = await availableCameras();
      cameraController = CameraController(cameras[0], ResolutionPreset.high);
      await cameraController.initialize();
      isCameraInitialized.value = true;
    }
  }

  void hideCamera() => isCameraVisible.value = false;

  Future<void> captureAndCheck() async {
    if (!cameraController.value.isInitialized) return;

    final XFile image = await cameraController.takePicture();
    hideCamera();

    // Navigate and wait for result
    final result = await Get.toNamed('/checkQuality', arguments: {
      'imagePath': image.path,
      'idType': idType,
    });

    if (result == true) {

      final verifyCtrl = Get.find<VerifyIdentityController>();
      verifyCtrl.isGovernmentIdVerified.value = true;

      // Go back to VerifyIdentityScreen
      Get.until((route) => Get.currentRoute == '/verifyIdentity');
    }
  }

  @override
  void onClose() {
    if (isCameraInitialized.value) cameraController.dispose();
    super.onClose();
  }
}
