import 'package:ebiz/data/repositories/auth_binding.dart';
import 'package:ebiz/routes/app_pages.dart';
import 'package:ebiz/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'EBiz',
      debugShowCheckedModeBanner: false,
      initialBinding: AuthBinding(), // Bind dependencies at startup
      initialRoute: AppRoutes.splash, // Set your first screen
      getPages: AppPages.pages, // Route map
    );
  }
}
