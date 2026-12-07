import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../config/app_config.dart';

class CustomTextWidget extends StatelessWidget {
  const CustomTextWidget({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.icon,
    this.obscureText = false,
    this.maxLines = 1,
    this.keyboardType,
    this.suffix,
    this.fontSize = 16,
    this.isGradient = true,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
  });

  final TextEditingController controller;
  final String? label;
  final String? hint;
  final IconData? icon;
  final bool obscureText;
  final int maxLines;
  final TextInputType? keyboardType;
  final Widget? suffix;
  final double fontSize;
  final bool isGradient;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final foregroundColor =
        textColor ?? (isGradient ? Colors.white : AppConfig.textPrimary);
    final outlineColor =
        borderColor ??
        (isGradient ? Colors.white.withValues(alpha: 0.30) : AppConfig.purple);
    return Container(
      decoration: BoxDecoration(
        gradient: isGradient
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF7052D8), Color(0xFF9B82EE)],
              )
            : null,
        color: isGradient
            ? Colors.transparent
            : backgroundColor ?? AppConfig.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: outlineColor),
        boxShadow: [
          BoxShadow(
            color: AppConfig.purple.withValues(alpha: 0.16),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: TextStyle(color: foregroundColor, fontSize: fontSize.sp),
        cursorColor: foregroundColor,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          labelStyle: TextStyle(color: foregroundColor, fontSize: fontSize.sp),
          hintStyle: TextStyle(
            color: foregroundColor.withValues(alpha: 0.72),
            fontSize: fontSize.sp,
          ),
          prefixIcon: icon == null ? null : Icon(icon, color: foregroundColor),
          suffixIcon: suffix == null
              ? null
              : IconTheme(
                  data: IconThemeData(color: foregroundColor),
                  child: suffix!,
                ),
          filled: true,
          fillColor: Colors.transparent,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.white, width: 1.4),
          ),
        ),
      ),
    );
  }
}
