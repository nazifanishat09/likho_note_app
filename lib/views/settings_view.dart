import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/app_controller.dart';
import '../widgets/app_navigation.dart';
import '../widgets/app_navigation_drawer.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Get.find<AppController>();
    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr)),
      drawer: const AppNavigationDrawer(),
      bottomNavigationBar: const AppBottomNavigationBar(),
      body: ListView(
        children: [
          Obx(
            () => SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: Text('dark_mode'.tr),
              value: app.isDark.value,
              onChanged: app.updateTheme,
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Text(
              'language'.tr,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Obx(
            () => RadioGroup<String>(
              groupValue: app.localeCode.value,
              onChanged: (value) =>
                  value == null ? null : app.changeLocale(value),
              child: const Column(
                children: [
                  RadioListTile<String>(value: 'en', title: Text('English')),
                  RadioListTile<String>(value: 'bn', title: Text('বাংলা')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
