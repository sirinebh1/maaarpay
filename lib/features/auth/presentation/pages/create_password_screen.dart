import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/constants/app_strings.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../controllers/create_password_controller.dart';

class CreatePasswordScreen extends StatelessWidget {
  final CreatePasswordController controller = Get.put(CreatePasswordController());

  Widget buildRequirementRow(String text, bool Function(String) rule, String value) {
    return Row(
      children: [
        Icon(Icons.check_circle, size: 16, color: controller.getRuleColor(rule, value)),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: controller.getRuleColor(rule, value),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget buildPasswordField(String label, TextEditingController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF909090), fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primary),
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            controller: ctrl,
            obscureText: true,
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: 'Enter your password',
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Obx(() {
            final password = controller.password.value;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                Image.asset('assets/images/logo.png', width: 81, height: 69),
                const SizedBox(height: 20),
                const Text("Create Your Password", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                const Text("Set a secure password to protect your account.",
                    style: TextStyle(fontSize: 16, color: Color(0xFF909090), fontWeight: FontWeight.bold)),
                const SizedBox(height: 30),
                buildPasswordField("Password", controller.passwordController),
                const SizedBox(height: 20),
                buildPasswordField("New Password", controller.newPasswordController),
                const SizedBox(height: 30),
                CustomButton(
                  text: AppStrings.continuer,
                  onPressed: () {},
                ),
                const SizedBox(height: 25),
                Center(
                  child: Text(
                    "Back to sign in",
                    style: TextStyle(
                      color: AppColors.link,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 33),
                const Text("Your password must include:", style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                buildRequirementRow("At least 8 characters", controller.hasMinLength, password),
                buildRequirementRow("One uppercase letter (A–Z)", controller.hasUppercase, password),
                buildRequirementRow("One lowercase letter (a–z)", controller.hasLowercase, password),
                buildRequirementRow("One number (0–9)", controller.hasDigit, password),
                buildRequirementRow("One special character (!@#\$%^&*)", controller.hasSpecialChar, password),
              ],
            );
          }),
        ),
      ),
    );
  }
}
