import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/services/secure_storage_service.dart';

class AppController extends GetxController {
  final isDark = false.obs;
  final localeCode = 'en'.obs;

  @override
  void onInit() {
    super.onInit();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final theme = await SecureStorageService.instance.read('theme_mode');
    final locale = await SecureStorageService.instance.read('locale');
    isDark.value = theme == 'dark';
    localeCode.value = locale == 'bn' ? 'bn' : 'en';
    await updateTheme(isDark.value);
    Get.updateLocale(Locale(localeCode.value));
  }

  Future<void> updateTheme(bool dark) async {
    isDark.value = dark;
    await SecureStorageService.instance.write(
      'theme_mode',
      dark ? 'dark' : 'light',
    );
    Get.changeThemeMode(dark ? ThemeMode.dark : ThemeMode.light);
  }

  Future<void> changeLocale(String code) async {
    localeCode.value = code;
    await SecureStorageService.instance.write('locale', code);
    Get.updateLocale(Locale(code));
  }
}
