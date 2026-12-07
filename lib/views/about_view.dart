import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../config/app_config.dart';

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('about'.tr)),
      body: ListView(
        padding: EdgeInsets.all(20.r),
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 20.w),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppConfig.authGradientStart,
                  AppConfig.authGradientEnd,
                ],
              ),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              children: [
                Container(
                  width: 76.r,
                  height: 76.r,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.note_alt_rounded,
                    size: 44.r,
                    color: AppConfig.purple,
                  ),
                ),
                SizedBox(height: 14.h),
                Text(
                  AppConfig.appName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'about_tagline'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 18.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          Text(
            'about_description'.tr,
            style: TextStyle(fontSize: 18.sp, height: 1.5),
          ),
          SizedBox(height: 20.h),
          Text(
            'about_features'.tr,
            style: TextStyle(
              color: AppConfig.purple,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 8.h),
          _FeatureTile(icon: Icons.edit_note, label: 'about_feature_notes'.tr),
          _FeatureTile(icon: Icons.search, label: 'about_feature_search'.tr),
          _FeatureTile(
            icon: Icons.delete_outline,
            label: 'about_feature_trash'.tr,
          ),
          _FeatureTile(
            icon: Icons.palette_outlined,
            label: 'about_feature_theme'.tr,
          ),
          _FeatureTile(
            icon: Icons.translate,
            label: 'about_feature_language'.tr,
          ),
          SizedBox(height: 16.h),
          Center(
            child: Text(
              'about_footer'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppConfig.textSecondary, fontSize: 16.sp),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppConfig.purple),
      title: Text(label),
    );
  }
}
