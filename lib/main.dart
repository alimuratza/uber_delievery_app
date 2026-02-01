import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'themes/app_theme.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const UberDeliveryApp());
}

class UberDeliveryApp extends StatelessWidget {
  const UberDeliveryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'UberDeliver',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        brightness: Brightness.light,
        primaryColor: AppTheme.primary,
        scaffoldBackgroundColor: AppTheme.background,
        colorScheme: const ColorScheme.light(
          primary: AppTheme.primary,
          secondary: AppTheme.secondary,
          surface: AppTheme.surface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppTheme.surface,
          elevation: 0,
          centerTitle: false,
        ),
      ),
      themeMode: ThemeMode.light,
      initialRoute: AppRoutes.splash,
      getPages: AppRoutes.routes,
    );
  }
}
