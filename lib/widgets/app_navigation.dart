import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../config/app_config.dart';
import '../controllers/auth_controller.dart';
import '../routes/app_routes.dart';

class AppNavigationDrawer extends StatelessWidget {
  const AppNavigationDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final currentRoute = Get.currentRoute;
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(20.w, 28.h, 20.w, 24.h),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppConfig.authGradientStart,
                    AppConfig.authGradientEnd,
                  ],
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52.r,
                    height: 52.r,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.note_alt_rounded,
                      size: 30.r,
                      color: AppConfig.purple,
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Text(
                    AppConfig.appName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            _DrawerItem(
              icon: Icons.home_outlined,
              label: 'home'.tr,
              selected: currentRoute == AppRoutes.home,
              onTap: () => _navigate(context, AppRoutes.home),
            ),
            _DrawerItem(
              icon: Icons.delete_outline,
              label: 'trash'.tr,
              selected: currentRoute == AppRoutes.trash,
              onTap: () => _navigate(context, AppRoutes.trash),
            ),
            _DrawerItem(
              icon: Icons.settings_outlined,
              label: 'settings'.tr,
              selected: currentRoute == AppRoutes.settings,
              onTap: () => _navigate(context, AppRoutes.settings),
            ),
            _DrawerItem(
              icon: Icons.info_outline,
              label: 'about'.tr,
              selected: currentRoute == AppRoutes.about,
              onTap: () => _navigate(context, AppRoutes.about),
            ),
            const Spacer(),
            const Divider(height: 1),
            _DrawerItem(
              icon: Icons.logout,
              label: 'logout'.tr,
              onTap: () async {
                Navigator.of(context).pop();
                await Get.find<AuthController>().logout();
                Get.offAllNamed(AppRoutes.login);
              },
            ),
            SizedBox(height: 12.h),
          ],
        ),
      ),
    );
  }

  void _navigate(BuildContext context, String route) {
    Navigator.of(context).pop();
    if (Get.currentRoute != route) Get.offNamed(route);
  }
}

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

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      selected: selected,
      selectedColor: AppConfig.purple,
      selectedTileColor: AppConfig.purpleLight,
      onTap: onTap,
    );
  }
}
