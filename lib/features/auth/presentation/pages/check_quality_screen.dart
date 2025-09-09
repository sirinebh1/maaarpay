import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/constants/app_strings.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/quality_check_icon.dart';
import '../controllers/check_quality_controller.dart';
import '../controllers/verify_identity_controller.dart';

class CheckQualityScreen extends GetView<CheckQualityController> {
  const CheckQualityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primary),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new_sharp,
                          color: AppColors.primary),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    controller.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ),
            Expanded(
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      width: 440,
                      height: 700,
                      margin: const EdgeInsets.only(top: 80),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: const Offset(0, -2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 24),
                      child: Column(
                        children: [
                          const SizedBox(height: 140), // space for image overlap
                          const QualityCheckIcon(),
                          const SizedBox(height: 13),

                          Text(
                            AppStrings.checkQualityTitle,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 13),
                          Text(
                            AppStrings.checkQualitySubtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),

                          const Spacer(),

                          CustomButton(
                            text: AppStrings.allClearContinue,
                            onPressed: () {
                              final verifyController =
                              Get.find<VerifyIdentityController>();
                              verifyController.verifyGovernmentId();
                              Get.until((route) =>
                              Get.currentRoute == AppRoutes.verifyIdentity);
                            },
                          ),

                          const SizedBox(height: 12),

                          GestureDetector(
                            onTap: () => Get.back(),
                            child: Text(
                              AppStrings.takeNewPhoto,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),


                  Positioned(
                    top: 20,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(controller.capturedImagePath),
                        width: 300,
                        height: 180,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
