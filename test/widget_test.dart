import 'package:flutter_test/flutter_test.dart';

import 'package:nova_bank/core/widgets/brand_mark.dart';
import 'package:nova_bank/main.dart';

void main() {
  testWidgets('Splash shows the brand mark then navigates to Home', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const NovaBankApp());
    await tester.pump();

    expect(find.byType(BrandMark), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.text('My Accounts'), findsOneWidget);
    expect(find.text('Quick Actions'), findsOneWidget);
  });
}
