import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../config/app_config.dart';
import '../../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';
import '../../widgets/app_primary_button.dart';
import '../../widgets/custom_text_widget.dart';

class SignupView extends StatefulWidget {
  const SignupView({super.key});

  @override
  State<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  bool hidePassword = true;

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    return Scaffold(
      appBar: AppBar(
        title: Text('create_account'.tr, style: TextStyle(fontSize: 18.sp)),
        backgroundColor: AppConfig.purple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppConfig.authGradientStart, AppConfig.authGradientEnd],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  Text(
                    'create_your_account'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'signup_subtitle'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppConfig.purpleLight,
                      fontSize: 18.sp,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 28.h),
                  CustomTextWidget(
                    controller: name,
                    label: 'name'.tr,
                    icon: Icons.person_outline,
                    fontSize: 18,
                  ),
                  SizedBox(height: 14.h),
                  CustomTextWidget(
                    controller: email,
                    label: 'email'.tr,
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                    fontSize: 18,
                  ),
                  SizedBox(height: 14.h),
                  CustomTextWidget(
                    controller: password,
                    label: 'password'.tr,
                    icon: Icons.lock_outline,
                    obscureText: hidePassword,
                    fontSize: 18,
                    suffix: IconButton(
                      icon: Icon(
                        hidePassword ? Icons.visibility_off : Icons.visibility,
                        color: Colors.white,
                      ),
                      onPressed: () =>
                          setState(() => hidePassword = !hidePassword),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Obx(
                    () => AppPrimaryButton(
                      label: 'sign_up'.tr,
                      loading: auth.isLoading.value,
                      fontSize: 18,
                      onPressed: () async {
                        if (name.text.trim().isEmpty ||
                            email.text.trim().isEmpty ||
                            password.text.isEmpty) {
                          Get.snackbar(
                            'missing_fields'.tr,
                            'fill_all_fields'.tr,
                          );
                          return;
                        }
                        final ok = await auth.register(
                          name.text.trim(),
                          email.text.trim(),
                          password.text,
                        );
                        if (ok) {
                          Get.snackbar(
                            'success'.tr,
                            'account_created_login'.tr,
                          );
                          Get.offAllNamed(AppRoutes.login);
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 12.h),
                  TextButton(
                    onPressed: () => Get.back(),
                    child: Text(
                      'have_account'.tr,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
