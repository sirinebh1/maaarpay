import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maaar_app/features/auth/presentation/pages/review_screen.dart';
import '../../../../app/constants/app_strings.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/identity_card.dart';
import '../controllers/verify_identity_controller.dart';

class VerifyIdentityScreen extends StatelessWidget {
  const VerifyIdentityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF911862)),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      padding: const EdgeInsets.all(9),
                      child: const Icon(Icons.arrow_back_ios_new_sharp, size: 24, color: Color(0xFF911862)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    AppStrings.verifyIdentityTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
              const SizedBox(height: 30),

              Obx(() {
                final controller = Get.find<VerifyIdentityController>();
                return IdentityCard(
                  icon: 'assets/images/id_icon.png',
                  title: AppStrings.govIdTitle,
                  subtitle: AppStrings.govIdSubtitle,
                  imageHeight: 94,
                  imageWidth: 167.47,
                  isVerified: controller.isGovernmentIdVerified.value, // NEW
                  onTap: () {
                    Get.toNamed(AppRoutes.selectIdType);
                  },
                );
              }),

              const SizedBox(height: 18),
                  IdentityCard(
                 icon: 'assets/images/selfie_icon.png',
                 title: AppStrings.selfieTitle,
                 subtitle: AppStrings.selfieSubtitle,
                    imageHeight: 63.99,
                    imageWidth: 56.01,
                 onTap: () {
                },
              ),
              const SizedBox(height: 40),
               CustomButton(
                text: AppStrings.verifyIdentityButton,
                onPressed: () {
                ReviewScreen(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
