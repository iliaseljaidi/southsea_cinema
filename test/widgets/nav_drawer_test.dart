import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

Future<void> openDrawer(WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(
      routes: {
        '/': (context) => Scaffold(appBar: AppBar(), drawer: const NavDrawer()),
        '/basket': (context) => const Text('Basket page'),
        '/settings': (context) => const Text('Settings page'),
      },
    ),
  );
  await tester.tap(find.byTooltip('Open navigation menu'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('My Basket opens the basket route', (WidgetTester tester) async {
    await openDrawer(tester);
    await tester.tap(find.text('My Basket'));
    await tester.pumpAndSettle();

    expect(find.text('Basket page'), findsOneWidget);
  });

  testWidgets('My Settings opens the settings route', (
    WidgetTester tester,
  ) async {
    await openDrawer(tester);
    await tester.tap(find.text('My Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Settings page'), findsOneWidget);
  });

  testWidgets('close button shuts the drawer', (WidgetTester tester) async {
    await openDrawer(tester);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    expect(find.byType(NavDrawer), findsNothing);
  });
}
