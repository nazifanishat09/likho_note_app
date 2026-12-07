import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../config/app_config.dart';
import '../routes/app_routes.dart';

class AppBottomNavigationBar extends StatelessWidget {
  const AppBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = Get.currentRoute;
    final selectedIndex = switch (currentRoute) {
      AppRoutes.trash => 1,
      AppRoutes.settings => 2,
      _ => 0,
    };

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [AppConfig.authGradientStart, AppConfig.authGradientEnd],
        ),
      ),
      child: NavigationBar(
        backgroundColor: Colors.transparent,
        indicatorColor: Colors.white.withValues(alpha: 0.22),
        labelTextStyle: const WidgetStatePropertyAll(
          TextStyle(color: Colors.white),
        ),
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          final route = switch (index) {
            1 => AppRoutes.trash,
            2 => AppRoutes.settings,
            _ => AppRoutes.home,
          };
          if (Get.currentRoute != route) Get.offNamed(route);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined, color: Colors.white),
            selectedIcon: const Icon(Icons.home, color: Colors.white),
            label: 'home'.tr,
          ),
          NavigationDestination(
            icon: const Icon(Icons.delete_outline, color: Colors.white),
            selectedIcon: const Icon(Icons.delete, color: Colors.white),
            label: 'trash'.tr,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
            selectedIcon: const Icon(Icons.settings, color: Colors.white),
            label: 'settings'.tr,
          ),
        ],
      ),
    );
  }
}
