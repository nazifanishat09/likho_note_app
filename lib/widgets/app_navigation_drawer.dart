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
            Container(
              margin: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 0),
              decoration: BoxDecoration(
                color: AppConfig.purple,
                borderRadius: BorderRadius.circular(14.r),
                boxShadow: [
                  BoxShadow(
                    color: AppConfig.purpleDark.withValues(alpha: 0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: _DrawerItem(
                icon: Icons.logout,
                label: 'logout'.tr,
                foregroundColor: Colors.white,
                onTap: () => _confirmLogout(context),
              ),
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

  Future<void> _confirmLogout(BuildContext context) async {
    Navigator.of(context).pop();
    final shouldLogout = await Get.dialog<bool>(
      AlertDialog(
        title: Text('logout'.tr),
        content: Text('logout_confirmation'.tr),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: Text('cancel'.tr),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppConfig.purple,
              foregroundColor: Colors.white,
            ),
            child: Text('logout'.tr),
          ),
        ],
      ),
    );
    if (shouldLogout != true) return;
    await Get.find<AuthController>().logout();
    Get.offAllNamed(AppRoutes.login);
  }
}

class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.selected = false,
    this.foregroundColor,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool selected;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: foregroundColor),
      title: Text(label, style: TextStyle(color: foregroundColor)),
      selected: selected,
      selectedColor: AppConfig.purple,
      selectedTileColor: AppConfig.purpleLight,
      onTap: onTap,
    );
  }
}
