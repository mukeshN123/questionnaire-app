import 'package:get/get.dart';
import 'package:questionnaire/App/bindings/auth_binding.dart';
import 'package:questionnaire/App/bindings/main_navigation_binding.dart';
import 'package:questionnaire/App/bindings/questionnaire_binding.dart';
import 'package:questionnaire/App/bindings/splash_binding.dart';
import 'package:questionnaire/presentation/Home/home_screen.dart';
import 'package:questionnaire/presentation/auth/login/login_screen.dart';
import 'package:questionnaire/presentation/auth/register/register_screen.dart';
import 'package:questionnaire/presentation/main_navigation/main_navigation_screen.dart';
import 'package:questionnaire/presentation/questionnaire/questionnaire_screen.dart';
import 'package:questionnaire/presentation/questionnaire/review_answers_screen.dart';
import 'package:questionnaire/presentation/questionnaire/success_screen.dart';
import 'package:questionnaire/presentation/spalsh/splash_screen.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => LoginScreen(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.register,
      page: () => RegisterScreen(),
      binding: AuthBinding(),
    ),

    GetPage(
      name: AppRoutes.main,
      page: () => const MainNavigationScreen(),
      binding: MainNavigationBinding(),
    ),

    GetPage(
      name: AppRoutes.questionnaire,
      page: () => const QuestionnaireScreen(),
      binding: QuestionnaireBinding(),
    ),

    GetPage(
      name: AppRoutes.reviewAnswers,
      page: () => const ReviewScreen(),
      binding: QuestionnaireBinding(),
    ),

    GetPage(
      name: AppRoutes.success,
      page: () => const SuccessScreen(),
    ),
  ];
}