import 'package:flutter/material.dart';

class QualityCheckIcon extends StatelessWidget {
  const QualityCheckIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74,
      height: 74,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFD8A6C0), // light pink background
      ),
      child: Image.asset(
        "assets/images/checkicon.png",
        width: 56,
        height: 56,
      ),
    );
  }
}
