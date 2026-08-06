import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:questionnaire/App/bindings/initial_binding.dart';
import 'package:questionnaire/App/routes/app_pages.dart';
import 'package:questionnaire/App/routes/app_routes.dart';
import 'app/theme/app_theme.dart';
import 'core/storage/hive_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('user');
  await Hive.openBox('submissions');

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Questionnaire App',

      theme: AppTheme.lightTheme,

      initialRoute: AppRoutes.splash,

      initialBinding: InitialBinding(),

      getPages: AppPages.pages,
    );
  }
}