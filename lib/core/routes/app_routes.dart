import 'package:byte_boutique/core/layout/main_layout.dart';
import 'package:byte_boutique/features/home/presentation/view/product_details_view.dart';
import 'package:byte_boutique/features/products/data/repo/products_repo_impl.dart';
//import 'package:byte_boutique/features/home/presentation/view/home_screen.dart';
import 'package:flutter/material.dart';

import 'package:byte_boutique/core/services/api_service.dart';
import 'package:byte_boutique/core/services/shared_preferences_service.dart';

import 'package:byte_boutique/features/auth/data/repo/auth_repo_impl.dart';
import 'package:byte_boutique/features/auth/presentation/view/register_screen.dart';
import 'package:byte_boutique/features/auth/presentation/view/sign_in_screen.dart';

import 'package:byte_boutique/features/onboarding/presentation/view/onboarding_second_screen.dart';
import 'package:byte_boutique/features/onboarding/presentation/view/onboarding_third_screen.dart';
import 'package:byte_boutique/features/onboarding/presentation/view/welcome_screen.dart';

import 'routes.dart';

class AppRoutes {
  AppRoutes._();

  static const String initialRoute = Routes.onboarding;

  static Map<String, WidgetBuilder> getRoutes({
    required SharedPreferencesService preferencesService,
    required ApiService apiService,
  }) {
    final authRepo = AuthRepoImpl(
      apiService: apiService,
      preferencesService: preferencesService,
    );
        final productsRepo = ProductsRepoImpl(apiService: apiService);

    return {
      // Onboarding
      Routes.onboarding: (context) => const WelcomeScreen(),
      Routes.onboardingSecond: (context) => const OnboardingSecondScreen(),
      Routes.onboardingThird: (context) =>
          OnboardingThirdScreen(preferencesService: preferencesService),

      // Authentication
      Routes.signIn: (context) => SignInScreen(authRepo: authRepo),
      Routes.register: (context) => const RegisterScreen(),

      // Main
      Routes.home: (context) => MainLayout(productsRepo: productsRepo),
      // Store
      Routes.productDetails: (context) => const ProductDetailsView(),
    };
  }
}
