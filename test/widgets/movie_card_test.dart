import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/views/movie_listing.dart';
import 'package:southsea_cinema/widgets/movie_card.dart';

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
  testWidgets('BOOK NOW opens the film page', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: MovieCard(movie: testMovie)),
      ),
    );

    expect(find.text('Rated 15'), findsOneWidget);
    await tester.tap(find.text('BOOK NOW'));
    await tester.pumpAndSettle();

    expect(find.byType(MovieListing), findsOneWidget);
    expect(find.text('Runtime: 1h 30m'), findsOneWidget);
  });
}
