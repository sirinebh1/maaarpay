import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';

class Option extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const Option({
    super.key,
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            // ✅ LEFT ICON
            CircleAvatar(
              radius: 18,
              backgroundColor:
              isSelected ? const Color(0xFFF39200) : Colors.grey.shade300,
              child: Icon(
                icon,
                size: 20,
                color: isSelected ? Colors.white : Colors.grey,
              ),
            ),
            const SizedBox(width: 12),

            // ✅ TITLE
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
            ),

            // ✅ CHECKMARK ICON
            Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? Colors.white : Colors.transparent,
                border: Border.all(
                  color: isSelected ? Colors.white : Colors.grey,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? const Icon(
                Icons.check,
                size: 16,
                color: AppColors.primary,
              )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
