import 'package:doctorhub_app/core/routes/app_routers.dart';
import 'package:doctorhub_app/core/routes/routes.dart';
import 'package:doctorhub_app/doc_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('DocApp renders onboarding screen successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      DocApp(appRouters: AppRouters(), initialRoute: Routes.onBoarding),
    );

    await tester.pumpAndSettle();

    // Verify Onboarding Screen is displayed
    expect(find.text('Get Started'), findsOneWidget);
  });
}
