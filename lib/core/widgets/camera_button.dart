import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CameraButton extends StatelessWidget {
  final VoidCallback? onTap;
  final double size;

  const CameraButton({
    super.key,
    this.onTap,
    this.size = 103,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer circle
          Container(
            width: size + 45,
            height: size + 45,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.withOpacity(0.7),
            ),
          ),
          // Inner main button
          Container(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
}
