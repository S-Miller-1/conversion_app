import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:conversion_app/main.dart';

void main() {
  testWidgets('Conversion app loads correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const ConversionApp());

    expect(find.text('Unit Conversion App'), findsOneWidget);
    expect(find.text('Convert'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
  });
}