import 'package:amman_crypto/app/bindings/theme_binding.dart';
import 'package:amman_crypto/app/controllers/theme_controller.dart';
import 'package:amman_crypto/app/routes/app_routes.dart';
import 'package:amman_crypto/app/theme/app_theme.dart';
import 'package:amman_crypto/app/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
  

class AmmanCryptoApp extends StatelessWidget {
  const AmmanCryptoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      init: ThemeController(),
      builder: (controller) {
        return GetMaterialApp(
          title: 'Amman Crypto',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: controller.themeMode .value,
          initialBinding: ThemeBinding(),
          getPages: AppRoutes.routes,
          defaultTransition: Transition.fade,
          home: const HomeView(),
        );
      },
    );
  }
}