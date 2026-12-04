import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/models/ticket_item.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/views/movie_listing.dart';

const Movie testMovie = Movie(
  id: 'test',
  title: 'Test Film',
  synopsis: 'A test film.',
  ageRating: '15',
  runtime: '1h 30m',
  screeningTime: 'Today 18:00',
  price: 10.0,
  posterImagePath: 'images/seven.jpeg',
);

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  testWidgets('shows the film details', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: MovieListing(movie: testMovie)),
    );

    expect(find.text('Test Film'), findsOneWidget);
    expect(find.text('Runtime: 1h 30m'), findsOneWidget);
    expect(find.text('Rating: 15'), findsOneWidget);
    expect(find.text('Today 18:00'), findsOneWidget);
    expect(find.text('A test film.'), findsOneWidget);
  });

  testWidgets('adds the chosen number of tickets', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: MovieListing(movie: testMovie)),
    );

    await tester.ensureVisible(find.byType(DropdownMenu<int>));
    await tester.tap(find.byType(DropdownMenu<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('3').last);
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Add to order'));
    await tester.tap(find.text('Add to order'));
    await tester.pump();

    final List<TicketItem> items = BasketRepository.instance.getItems();
    expect(items.length, 1);
    expect(items.first.quantity, 3);
    expect(items.first.lineTotal, 30.0);
    expect(find.text('Added 3 ticket(s) for Test Film'), findsOneWidget);
  });
}
