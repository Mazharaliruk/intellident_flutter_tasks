import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/routes/app_routes.dart';
import 'app/themes/app_themes.dart';
import 'app/modules/settings/theme_controller.dart';

/// Main entry point of the application
void main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize GetStorage for local data persistence
  await GetStorage.init();
  
  // Initialize ThemeController
  Get.put(ThemeController());
  
  runApp(const IntelliDentApp());
}

/// Root application widget
class IntelliDentApp extends StatelessWidget {
  const IntelliDentApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    // Get theme controller
    final themeController = Get.find<ThemeController>();
    
    return Obx(() => GetMaterialApp(
          // App configuration
          title: 'IntelliDent AI',
          debugShowCheckedModeBanner: false,
          
          // Theme configuration
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeController.themeMode,
          
          // Routes configuration
          initialRoute: AppRoutes.getInitialRoute(),
          getPages: AppRoutes.routes,
          
          // Default transitions
          defaultTransition: Transition.fade,
          transitionDuration: const Duration(milliseconds: 300),
        ));
  }
}
