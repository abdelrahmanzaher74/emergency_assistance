import 'dart:ui';

import 'package:emergency_assistancee/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows each emergency service once', (tester) async {
    tester.view.physicalSize = const Size(1080, 3200);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const EmergencyApp());

    for (final number in ['122', '123', '180', '01221110000', '121', '129', '126']) {
      expect(find.text(number), findsOneWidget);
    }
  });

  testWidgets('asks before opening the dialer', (tester) async {
    await tester.pumpWidget(const EmergencyApp());

    await tester.tap(find.text('Police'));
    await tester.pumpAndSettle();
    expect(find.text('Call 122?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Call 122?'), findsNothing);
  });

  testWidgets('opens the first aid articles', (tester) async {
    await tester.pumpWidget(const EmergencyApp());

    await tester.tap(find.text('First Aid Steps'));
    await tester.pumpAndSettle();

    expect(find.text('CPR'), findsWidgets);
  });

  testWidgets('explains what the app does', (tester) async {
    await tester.pumpWidget(const EmergencyApp());

    await tester.tap(find.byTooltip('About'));
    await tester.pumpAndSettle();
    expect(find.text('About this app'), findsOneWidget);

    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('About this app'), findsNothing);
  });
}
