import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:byte_boutique/core/routes/app_routes.dart';
import 'package:byte_boutique/core/routes/routes.dart';
import 'package:byte_boutique/core/services/api_service.dart';
import 'package:byte_boutique/core/services/shared_preferences_service.dart';
import 'package:byte_boutique/core/theme/app_theme.dart';

String getInitialRoute(SharedPreferencesService preferencesService) {
  if (preferencesService.hasToken) {
    return Routes.home;
  }

  if (preferencesService.hasSeenOnboarding) {
    return Routes.signIn;
  }

  return Routes.onboarding;
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferencesService = await SharedPreferencesService.create();
  final apiService = ApiService();

  final initialRoute = getInitialRoute(preferencesService);

  runApp(
    MyApp(
      initialRoute: initialRoute,
      preferencesService: preferencesService,
      apiService: apiService,
    ),
  );
}

class MyApp extends StatelessWidget {
  final String initialRoute;
  final SharedPreferencesService preferencesService;
  final ApiService apiService;

  const MyApp({
    super.key,
    required this.initialRoute,
    required this.preferencesService,
    required this.apiService,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Byte Boutique',
          theme: AppTheme.lightTheme,
          initialRoute: initialRoute,
          routes: AppRoutes.getRoutes(
            preferencesService: preferencesService,
            apiService: apiService,
          ),
        );
      },
    );
  }
}
