import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';

class IdentityCard extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final double imageHeight;
  final double imageWidth;
  final bool isVerified;

  const IdentityCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.imageHeight = 50,
    this.imageWidth = 50,
    this.isVerified = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 378,
        height: 300,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primary),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              icon,
              width: imageWidth,
              height: imageHeight,
            ),

            // Green check below image
            if (isVerified)
              const SizedBox(height: 8),
            if (isVerified)
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 32,
              ),

            const SizedBox(height: 11),
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 11),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.secondary, fontSize: 16),
            ),
            const SizedBox(height: 20),

            // Arrow remains at the bottom
            const CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.primary,
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
