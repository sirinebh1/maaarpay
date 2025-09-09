import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:camera/camera.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/widgets/camera_button.dart';
import '../controllers/caputre_id_controller.dart';

class CaptureIdScreen extends GetView<CaptureIdController> {
  const CaptureIdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return Stack(
          children: [

            Positioned.fill(
              child: Image.asset(
                'assets/images/background.jpg',
                fit: BoxFit.cover,
              ),
            ),

            // Close icon
            Positioned(
              top: 63,
              left: 31,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: AppColors.primary,
                      width: 2,
                    ),
                  ),
                  child: const Center(
                    child: Icon(Icons.close, color: AppColors.primary, size: 24),
                  ),
                ),
              ),
            ),

            Positioned(
              top: 155,
              left: 31,
              child: SizedBox(
                width: 338,
                height: 91,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.idType,
                      style: const TextStyle(
                        fontFamily: 'Raleway',
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: AppColors.background,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      controller.subtitle,
                      style: const TextStyle(
                        fontFamily: 'CaviarDreams',
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.border,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Placeholder Image
            Positioned(
              top: 260,
              left: 31,
              right: 31,
              child: Image.asset(
                controller.placeholderImage,
                width: 337,
                height: 232,
              ),
            ),

            if (!controller.isCameraVisible.value)
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CameraButton(
                      onTap: () async {
                        await controller.showCamera();
                      },
                    ),
                  ],
                ),
              ),

            // Camera overlay
            if (controller.isCameraVisible.value)
              Positioned.fill(
                child: Stack(
                  children: [
                    if (controller.isCameraInitialized.value)
                      CameraPreview(controller.cameraController)
                    else
                      const Center(child: CircularProgressIndicator()),

                    // Close button
                    Positioned(
                      top: 40,
                      left: 10,
                      child: IconButton(
                        icon: const Icon(Icons.close, color: Colors.black),
                        onPressed: controller.hideCamera,
                      ),
                    ),


                    Positioned(
                      bottom: 40,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CameraButton(
                            onTap: () async {
                              await controller.captureAndCheck();
                            },
                          ),
                          const SizedBox(width: 20),
                          GestureDetector(
                            onTap: () {
                            },
                            child: Container(
                              width: 53,
                              height: 53,

                              child: const Icon(
                                Icons.flash_on,
                                color: Colors.white,
                                size: 53,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      }),
    );
  }
}
