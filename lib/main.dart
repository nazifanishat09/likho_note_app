import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'config/app_config.dart';
import 'controllers/app_controller.dart';
import 'controllers/auth_controller.dart';
import 'controllers/note_controller.dart';
import 'localization/app_translations.dart';
import 'routes/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(AppController());
  Get.put(AuthController());
  Get.put(NoteController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Get.find<AppController>();
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, _) => Obx(
        () => GetMaterialApp(
          title: AppConfig.appName,
          debugShowCheckedModeBanner: false,
          themeMode: app.isDark.value ? ThemeMode.dark : ThemeMode.light,
          theme: _lightTheme,
          darkTheme: _darkTheme,
          locale: Locale(app.localeCode.value),
          fallbackLocale: const Locale('en'),
          translations: AppTranslations(),
          initialRoute: AppRoutes.splash,
          getPages: AppRoutes.pages,
        ),
      ),
    );
  }
}

final _appBodyTextTheme = const TextTheme(
  bodyLarge: TextStyle(fontSize: 18),
  bodyMedium: TextStyle(fontSize: 18),
  bodySmall: TextStyle(fontSize: 18),
).apply(fontFamily: 'Times New Roman');

ThemeData get _lightTheme => ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  fontFamily: 'Times New Roman',
  textTheme: _appBodyTextTheme,
  scaffoldBackgroundColor: AppConfig.background,
  primaryColor: AppConfig.purple,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppConfig.purple,
    brightness: Brightness.light,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: AppConfig.purple,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: false,
  ),
  popupMenuTheme: const PopupMenuThemeData(
    textStyle: TextStyle(fontSize: 18, fontFamily: 'Times New Roman'),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
  ),
);

ThemeData get _darkTheme => ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  fontFamily: 'Times New Roman',
  textTheme: _appBodyTextTheme,
  scaffoldBackgroundColor: AppConfig.darkBackground,
  primaryColor: AppConfig.purple,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppConfig.purple,
    brightness: Brightness.dark,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: AppConfig.purple,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: false,
  ),
  popupMenuTheme: const PopupMenuThemeData(
    textStyle: TextStyle(fontSize: 18, fontFamily: 'Times New Roman'),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    ),
  ),
);
