import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_travel_system/app/app.dart';

void main() {
  testWidgets('app boots into a MaterialApp shell',
      (WidgetTester tester) async {
    await tester.pumpWidget(const TravelApp());
    await tester.pump();

    expect(find.byType(TravelApp), findsOneWidget);
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
