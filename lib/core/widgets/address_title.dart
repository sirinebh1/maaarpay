import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:maaar_app/app/theme/app_colors.dart';

import '../../features/auth/presentation/pages/personal_info_screen.dart';

class AddressTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const AddressTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading:GestureDetector(
        onTap: () => Get.to(() => PersonalInfoScreen()),
        child: const Icon(Icons.location_on_outlined , color: AppColors.primary),
      ),
      title: Text(title, style: const TextStyle(color: Colors.grey)),
      subtitle: Text(subtitle, style: const TextStyle(fontWeight: FontWeight.bold)),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: onTap,
    );
  }
}
