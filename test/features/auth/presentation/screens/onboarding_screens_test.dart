import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:swift_bite/core/services/SharedPrefsService.dart';
import 'package:swift_bite/core/theme/app_theme.dart';
import 'package:swift_bite/features/auth/presentation/screens/onboarding_screens.dart';

void main() {
  testWidgets('onboarding controls match the current page', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await SharedPrefsService.init();

    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.lightTheme, home: const OnboardingScreens()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Back'), findsNothing);
    expect(find.text('Next'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Back'), findsOneWidget);
    expect(find.text('Find the best food near you'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();

    expect(find.text('Back'), findsNothing);
    expect(find.text('Fast delivery to your door'), findsOneWidget);
  });
}
