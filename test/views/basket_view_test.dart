import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/models/ticket_item.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/views/basket_view.dart';
import 'package:southsea_cinema/database/cinema_db.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const Movie testMovie = Movie(
  id: 'test',
  title: 'Test Film',
  synopsis: 'A test film.',
  ageRating: '15',
  runtime: '1h 30m',
  screeningTime: 'Today 18:00',
  price: 10.0,
  posterImagePath: 'images/test.jpg',
);

Future<void> openBasket(WidgetTester tester) async {
  await tester.runAsync(() async {
    await tester.pumpWidget(const MaterialApp(home: BasketView()));
    await tester.pumpAndSettle();
  });
  await tester.pump();
}

Future<void> tapCheckout(WidgetTester tester) async {
  await tester.ensureVisible(find.text('CHECKOUT'));
  await tester.runAsync(() async {
    await tester.tap(find.text('CHECKOUT'));
    await Future<void>.delayed(const Duration(milliseconds: 200));
  });
  await tester.pumpAndSettle();
}

void main() {
  setUp(() async {
    BasketRepository.instance.clear();
    sqfliteFfiInit();
    final Database db = await databaseFactoryFfiNoIsolate.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: CinemaDatabase.instance.createTables,
      ),
    );
    CinemaDatabase.instance.setDatabase(db);
  });

  tearDown(() async {
    await CinemaDatabase.instance.close();
  });

  testWidgets('shows both empty messages', (WidgetTester tester) async {
    await openBasket(tester);
    expect(find.text('Your basket is empty'), findsOneWidget);
    expect(find.text('No past bookings yet'), findsOneWidget);
  });

  testWidgets('checkout saves and lists the booking', (
    WidgetTester tester,
  ) async {
    BasketRepository.instance.addItem(
      const TicketItem(movie: testMovie, quantity: 2),
    );
    await openBasket(tester);
    await tapCheckout(tester);

    expect(BasketRepository.instance.getItems(), isEmpty);
    expect(find.text('Booking #1001 confirmed'), findsOneWidget);
    expect(find.text('Booking #1001'), findsOneWidget);
    expect(find.text('£20.00'), findsOneWidget);
  });

  testWidgets('failed save keeps the basket', (WidgetTester tester) async {
    BasketRepository.instance.addItem(
      const TicketItem(movie: testMovie, quantity: 1),
    );
    await tester.runAsync(() async {
      final Database db = await CinemaDatabase.instance.database;
      await db.execute('DROP TABLE bookings');
    });
    await openBasket(tester);
    await tapCheckout(tester);

    expect(BasketRepository.instance.getItems().length, 1);
    expect(find.textContaining('Could not save your booking'), findsOneWidget);
  });
  testWidgets('deletes only the middle film', (WidgetTester tester) async {
    for (final String title in <String>['First', 'Middle', 'Last']) {
      BasketRepository.instance.addItem(
        TicketItem(
          movie: Movie(
            id: title,
            title: title,
            synopsis: 'Test',
            ageRating: '15',
            runtime: '1h',
            screeningTime: 'Today',
            price: 10.0,
            posterImagePath: 'images/test.jpg',
          ),
          quantity: 1,
        ),
      );
    }
    await openBasket(tester);

    final Finder middleDelete = find.byKey(const ValueKey<String>('delete_1'));
    await tester.ensureVisible(middleDelete);
    await tester.tap(middleDelete);
    await tester.pump();

    expect(find.text('1 x First'), findsOneWidget);
    expect(find.text('1 x Middle'), findsNothing);
    expect(find.text('1 x Last'), findsOneWidget);
  });
}
