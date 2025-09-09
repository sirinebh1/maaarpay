import 'package:get/get.dart';
import 'package:maaar_app/features/auth/presentation/pages/signup_screen.dart';
import '../../features/auth/bindings/caputre_id_bndings.dart';
import '../../features/auth/bindings/check_quality_bindings.dart';
import '../../features/auth/bindings/get_verified_bindings.dart';
import '../../features/auth/bindings/personal_info_bindings.dart';
import '../../features/auth/bindings/sing_up_bindings.dart';
import '../../features/auth/bindings/create_password_binding.dart';
import '../../features/auth/bindings/verify_identity_bindings.dart';
import '../../features/auth/presentation/controllers/caputre_id_controller.dart';
import '../../features/auth/presentation/controllers/search_address_controller.dart';
import '../../features/auth/presentation/pages/capture_id_screen.dart';
import '../../features/auth/presentation/pages/check_quality_screen.dart';
import '../../features/auth/presentation/pages/create_password_screen.dart';
import '../../features/auth/presentation/pages/get_verified_screen.dart';
import '../../features/auth/presentation/pages/personal_info_screen.dart';
import '../../features/auth/presentation/pages/search_address_screen.dart';
import '../../features/auth/presentation/pages/verify_identity_screen.dart';
import 'app_routes.dart';
import '../../features/auth/presentation/pages/verify_code_screen.dart';
import '../../features/auth/bindings/verify_code_binding.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.signup,
      page: () => const SignupScreen(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: AppRoutes.verifyCode,
      page: () =>  VerifyCodeScreen(),
      binding: VerifyCodeBinding(),
    ),
    GetPage(
      name: AppRoutes.createPassword,
      page: () =>  CreatePasswordScreen(),
      binding: CreatePasswordBinding(),
    ),
    GetPage(
      name: AppRoutes.searchAddress,
      page: () => SearchAddressScreen(),
      binding: BindingsBuilder(() => Get.put(SearchAddressController())),
    ),
    GetPage(
      name: AppRoutes.personalInfo,
      page: () => PersonalInfoScreen(),
      binding:PersonalInfoBindings(),
    ),
    GetPage(
      name: AppRoutes.verifyIdentity,
      page: () => const VerifyIdentityScreen(),
      binding: VerifyIdentityBinding(),
    ),
    GetPage(
      name: AppRoutes.selectIdType,
      page: () => const GetVerifiedScreen(),
      binding: GetVerifiedBindings(),
    ),
    GetPage(
      name: AppRoutes.captureId,
      page: () => const CaptureIdScreen(),
      binding: CaptureIdBinding(),
    ),
    GetPage(
      name: AppRoutes.checkQuality,
      page: () => const CheckQualityScreen(),
      binding: CheckQualityBinding(),
    ),



  ];
}
