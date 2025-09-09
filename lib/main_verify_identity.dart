import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maaar_app/app/routes/app_pages.dart';
import 'package:maaar_app/app/routes/app_routes.dart';
import 'package:maaar_app/features/auth/bindings/verify_identity_bindings.dart';

void main() {

  runApp(const VerifyIdentityApp());
}

class VerifyIdentityApp extends StatelessWidget {
  const VerifyIdentityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.verifyIdentity,
      getPages: AppPages.pages,
      initialBinding:  VerifyIdentityBinding(),
    );
  }
}
