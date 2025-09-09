import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maaar_app/app/constants/app_strings.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/option.dart';
import '../controllers/get_verified_controller.dart';

class GetVerifiedScreen extends StatelessWidget {
  const GetVerifiedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GetVerifiedController>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                  child: const Icon(Icons.arrow_back_ios_new_sharp, color: AppColors.primary),
                ),
              ),

              const SizedBox(height: 24),
              const Text(
                AppStrings.selectIdTitle,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              const Text(
                  AppStrings.selectIdSubtitle,
                style: TextStyle(fontSize: 24, color: AppColors.gray),
              ),

              const SizedBox(height: 24),

              Obx(() => Column(
                children: [
                  Option(
                    title: AppStrings.passport,
                    icon: Icons.book,
                    isSelected: controller.isSelected(AppStrings.passport),
                    onTap: () => controller.selectId(AppStrings.passport),
                  ),
                  const SizedBox(height: 12),

                  Option(
                    title: AppStrings.nationalId,
                    icon: Icons.credit_card,
                    isSelected: controller.isSelected(AppStrings.nationalId,),
                    onTap: () => controller.selectId(AppStrings.nationalId,),
                  ),
                  const SizedBox(height: 12),

                  Option(
                    title: AppStrings.driverLicence,
                    icon: Icons.badge,
                    isSelected: controller.isSelected(AppStrings.driverLicence),
                    onTap: () => controller.selectId(AppStrings.driverLicence),
                  ),
                ],
              )),


              const Spacer(),

              CustomButton(
                text: AppStrings.continueButton,
                onPressed: () {
                  if (controller.selectedId.value != null) {
                    Get.toNamed(
                      AppRoutes.captureId,
                      arguments: {'idType': controller.selectedId.value},
                    );
                          }
                  },
              )
            ],
          ),
        ),
      ),
    );
  }



}
