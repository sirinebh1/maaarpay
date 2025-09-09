import 'package:flutter/material.dart';

import '../../assets/app_assets.dart';

class LocationMapPlaceholder extends StatelessWidget {
  const LocationMapPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: Colors.grey.shade300,
      alignment: Alignment.center,
      child:Image.asset(AppAssets.map),
    );
  }
}