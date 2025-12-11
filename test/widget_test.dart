import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:drawer_app/drawer_app.dart';

void main() {
  testWidgets('Drawer shows Principale item', (tester) async {
    await tester.pumpWidget(MaterialApp(home: Scaffold(drawer: GmailDrawer())));

    // Ouvre le Drawer
    ScaffoldState state = tester.firstState(find.byType(Scaffold));
    state.openDrawer();
    await tester.pumpAndSettle();

    expect(find.text('Principale'), findsOneWidget);
  });
}
