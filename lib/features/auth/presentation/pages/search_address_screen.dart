import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/routes/app_routes.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/widgets/address_title.dart';
import '../../../../core/widgets/location_map_placeholder.dart';
import '../controllers/search_address_controller.dart';

class SearchAddressScreen extends GetView<SearchAddressController> {
  const SearchAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
              child: Text(
                      "Search address", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
          ),
              ),
              const SizedBox(height: 20),
              TextField(
                onChanged: controller.searchText,
                decoration: InputDecoration(
                  hintText: 'Placeholder',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: const Color(0xFFF2F4F8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: const [
                  Icon(Icons.near_me_outlined, color: AppColors.primary),
                  SizedBox(width: 8),
                  Text('Current location', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                ],
              ),
              const LocationMapPlaceholder(),
              const SizedBox(height: 16),
              const Text("Address", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              Expanded(
                child: Obx(() {
                  return ListView.separated(
                    itemCount: controller.addresses.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, index) {
                      final item = controller.addresses[index];
                      return AddressTile(
                        title: item['title']!,
                        subtitle: item['subtitle']!,
                        onTap: () => Get.toNamed(AppRoutes.personalInfo),

                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
