import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:maaar_app/app/routes/app_pages.dart';
import 'package:maaar_app/app/routes/app_routes.dart';

import 'features/auth/bindings/search_adress_bindings.dart';


void main() {
  runApp(const SearchAddressApp());
}

class SearchAddressApp extends StatelessWidget {
  const SearchAddressApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.searchAddress,
      getPages: AppPages.pages,
        initialBinding:  SearchAdressBindings(),
    );
  }
}
