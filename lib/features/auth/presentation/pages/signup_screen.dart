import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../assets/app_assets.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../app/constants/app_strings.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../controllers/signup_controller.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SignupController>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              InkWell(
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
              const SizedBox(height: 24),
              Center(
                child: Image.asset(AppAssets.logo, height: 69),
              ),
              const SizedBox(height: 24),
              Text(AppStrings.welcomeTitle, style: AppTextStyles.title),
              const SizedBox(height: 5),
              Text(AppStrings.welcomeSubtitle, style: AppTextStyles.subtitle),
              const SizedBox(height: 24),
              CustomTextField(
                label: "Your email",
                hint: "kenzi.lawson@example.com",
                controller: controller.emailController,
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: "Send OTP",
                onPressed: controller.sendOTP,
              ),
              const SizedBox(height: 16),
              Text(AppStrings.verifyText, style: AppTextStyles.small),
              const SizedBox(height: 150),
              const Center(
                child: Text("Or sign up with", style: AppTextStyles.subtitle),
              ),
              const SizedBox(height: 16),
              _buildSocialButtons(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: () {},
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF9B9B9B)),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            child: Row(
              children: [
                const Icon(Icons.apple, color: Colors.black),
                const SizedBox(width: 8),
                const Text("Apple", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 20),
        InkWell(
          onTap: () {},
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF9B9B9B)),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            child: Row(
              children: [
                Image.asset(AppAssets.googleLogo, width: 20, height: 24),
                const SizedBox(width: 8),
                const Text("Google", style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
