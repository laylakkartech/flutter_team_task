import 'package:byte_boutique/core/services/api_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:byte_boutique/core/routes/routes.dart';
import 'package:byte_boutique/core/services/shared_preferences_service.dart';
import 'package:byte_boutique/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('First-time user should see onboarding screen', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    final preferencesService = await SharedPreferencesService.create();

    await tester.pumpWidget(
      MyApp(
        initialRoute: Routes.onboarding,
        preferencesService: preferencesService,
        apiService: ApiService(),
      ),
    );

    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('WELLCOME TO\nBYTE BOUTIQUE'), findsOneWidget);
  });
}
