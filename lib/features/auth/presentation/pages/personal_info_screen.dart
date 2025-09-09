import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/constants/app_strings.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../controllers/personal_info_controller.dart';

class PersonalInfoScreen extends StatelessWidget {
  PersonalInfoScreen({super.key});

  final PersonalInfoController controller = Get.put(PersonalInfoController());

  final TextEditingController aptController =
  TextEditingController(text: AppStrings.aptHint);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.4,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/map.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 40,
                    left: 16,
                    child:  InkWell(
                      onTap: () => Get.back(),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color:  const Color(0xFF911862)),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        padding:  const EdgeInsets.all(9),
                        child:  const Icon(Icons.arrow_back_ios_new_sharp, size: 24, color: Color(0xFF911862)),
                      ),
                    ),
                  ),
                  Obx(
                        () => Positioned(
                      top: 100,
                      left: 20,
                      child: Chip(
                        backgroundColor: AppColors.primary,
                        label: Text(
                          controller.selectedAddress.value.isEmpty
                              ? AppStrings.addressHint
                              : controller.selectedAddress.value,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),


            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    AppStrings.addressDetail,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    AppStrings.optionalNote,
                    style: TextStyle(color: AppColors.gray),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    AppStrings.streetAddress,
                    style: TextStyle(color: AppColors.gray),
                  ),
                  const SizedBox(height: 6),
                  Obx(() => Container(
                    width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 16),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.primary),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        controller.selectedAddress.value.isEmpty
                            ? AppStrings.addressHint
                            : controller.selectedAddress.value,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),


                  const Text(
                    AppStrings.aptSuiteNumber,
                    style: TextStyle(color: AppColors.gray),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: aptController,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 16),
                      hintText: AppStrings.aptHint,
                      hintStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: AppColors.primary),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: AppColors.primary),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide:
                        const BorderSide(color: AppColors.primary),
                      ),
                    ),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Continue button
                  CustomButton(
                    text: AppStrings.continueText,
                    onPressed: () {
                      print('Address: ${controller.selectedAddress.value}');
                      print('Apt/Suite: ${aptController.text}');
                    },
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
