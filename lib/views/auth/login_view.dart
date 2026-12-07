import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../config/app_config.dart';
import '../../controllers/auth_controller.dart';
import '../../routes/app_routes.dart';
import '../../widgets/app_primary_button.dart';
import '../../widgets/custom_text_widget.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final email = TextEditingController();
  final password = TextEditingController();
  bool hidePassword = true;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    return Scaffold(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Transform.translate(
                    offset: Offset(0, -100.h),
                    child: Center(
                      child: Container(
                        width: 76.r,
                        height: 76.r,
                        decoration: const BoxDecoration(
                          color: AppConfig.purpleLight,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.note_alt_rounded,
                          size: 42,
                          color: AppConfig.purple,
                        ),
                      ),
                    ),
                  ),
                  Transform.translate(
                    offset: Offset(0, -50.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 24.h),
                        Text(
                          'welcome_back'.tr,
                          style: TextStyle(
                            fontSize: 26.sp,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          'login_subtitle'.tr,
                          style: TextStyle(
                            color: AppConfig.purpleLight,
                            fontSize: 18.sp,
                          ),
                        ),
                        SizedBox(height: 28.h),
                        CustomTextWidget(
                          controller: email,
                          label: 'email'.tr,
                          hint: 'email_hint'.tr,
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
                              hidePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.white,
                            ),
                            onPressed: () =>
                                setState(() => hidePassword = !hidePassword),
                          ),
                        ),
                        SizedBox(height: 24.h),
                        Obx(
                          () => AppPrimaryButton(
                            label: 'login'.tr,
                            loading: auth.isLoading.value,
                            fontSize: 18,
                            onPressed: () async {
                              if (email.text.trim().isEmpty ||
                                  password.text.isEmpty) {
                                Get.snackbar(
                                  'missing_fields'.tr,
                                  'fill_all_fields'.tr,
                                );
                                return;
                              }
                              final ok = await auth.login(
                                email.text.trim(),
                                password.text,
                              );
                              if (ok) Get.offAllNamed(AppRoutes.home);
                            },
                          ),
                        ),
                        SizedBox(height: 18.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'no_account'.tr,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18.sp,
                              ),
                            ),
                            TextButton(
                              onPressed: () => Get.toNamed(AppRoutes.signup),
                              child: Text(
                                'sign_up'.tr,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18.sp,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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
