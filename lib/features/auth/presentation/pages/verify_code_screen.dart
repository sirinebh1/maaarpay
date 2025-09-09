import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../assets/app_assets.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../app/constants/app_strings.dart';
import '../controllers/verify_code_controller.dart';

class VerifyCodeScreen extends StatelessWidget {
  final VerifyCodeController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [ Container(
              decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF911862)),
              borderRadius: BorderRadius.circular(25),
            ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_sharp, color: Color(0xFF911862)),
                onPressed: () => Get.back(),
              ),
            ),
              const SizedBox(height: 16),
              Image.asset(AppAssets.logo, width: 80, height: 65),
              const SizedBox(height: 32),
              Text(AppStrings.enterCodeTitle, style: AppTextStyles.title),
              const SizedBox(height: 8),
              Text(AppStrings.enterCodeSubtitle, style: AppTextStyles.subtitle),
              const SizedBox(height: 24),

              // Input OTP fields
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (index) {
                  return Container(
                    width: 48,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    child: TextField(
                      controller: controller.controllers[index],
                      focusNode: controller.focusNodes[index],
                      onChanged: (value) => controller.updateCode(index, value),
                      maxLength: 1,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        counterText: "",
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.zero,
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFFE0E0E0),
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(
                            color: Color(0xFF911862),
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 16),
              Center(
                child: Text.rich(
                  TextSpan(
                    text: AppStrings.codeNotReceived,
                    style: AppTextStyles.linkText,
                    children: [
                      TextSpan(
                        text: " ${AppStrings.resend}",
                        style: AppTextStyles.resendText,
                      )
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 40),

              CustomButton(
                text: AppStrings.verify,
                onPressed: controller.verifyCode,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
