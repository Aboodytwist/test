import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:test_test/main.dart';

void main() {
  testWidgets("to do app", (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(TodoScreen), findsOneWidget);

    final textField = find.byKey(const Key('todoTextField'));
    expect(textField, findsOneWidget);
    expect(find.byType(ListTile), findsNothing);

    final addButton = find.byKey(const Key('addButton'));
    expect(addButton, findsOneWidget);

    await tester.enterText(textField, 'test');
    await tester.tap(addButton);

    await tester.pump();

    expect(find.text('test'), findsOneWidget);
    await tester.enterText(textField, 'test2');
    await tester.tap(addButton);
    await tester.pump();
  });
}
