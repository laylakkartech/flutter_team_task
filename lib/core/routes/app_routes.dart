import 'package:byte_boutique/core/layout/main_layout.dart';
import 'package:byte_boutique/features/store/presentation/product_details_view.dart';
import 'package:byte_boutique/features/onboarding/presentation/view/onboarding_second_screen.dart';
import 'package:byte_boutique/features/onboarding/presentation/view/onboarding_third_screen.dart';
import 'package:byte_boutique/features/onboarding/presentation/view/welcome_screen.dart';
import 'package:flutter/material.dart';

import 'routes.dart';

// Import screens here

class AppRoutes {
  AppRoutes._();

  static const String initialRoute = Routes.onboarding;

  static final Map<String, WidgetBuilder> routes = {
    // Onboarding
    Routes.onboarding: (context) => const WelcomeScreen(),
    Routes.onboardingSecond: (context) => const OnboardingSecondScreen(),
    Routes.onboardingThird: (context) => const OnboardingThirdScreen(),

    // Authentication
    // Routes.signIn: (context) => const SignInView(),
    // Routes.register: (context) => const RegisterView(),
    // Routes.recoveryPassword: (context) => const RecoveryPasswordView(),

    // Main
    Routes.home: (context) => const MainLayout(),

    // Store
    Routes.productDetails: (context) => const ProductDetailsView(),
    // Routes.search: (context) => const SearchView(),
    // Routes.favourite: (context) => const FavouriteView(),
    // Routes.cart: (context) => const CartView(),

    // User
    // Routes.profile: (context) => const ProfileView(),
    // Routes.notifications: (context) => const NotificationsView(),
  };
}
