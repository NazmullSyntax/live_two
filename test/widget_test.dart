// This is a basic Flutter widget test.
//
// Use the WidgetTester utility in the flutter_test package to perform actions
// and verify widgets in the widget tree.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:deshexplorer/main.dart';

void main() {
  testWidgets('App starts and shows splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const DeshExplorerApp());
    await tester.pump();

    expect(find.text('DeshExplorer'), findsOneWidget);
    expect(find.byIcon(Icons.explore), findsOneWidget);
  });
}
