import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/booking.dart';

void main() {
  const Booking booking = Booking(
    bookingNumber: 1004,
    summary: '2 x Se7en',
    total: 19.0,
    date: '01/01/2026 09:05',
  );

  test('new booking has no id and converts to a map', () {
    expect(booking.id, isNull);
    expect(booking.toMap(), <String, Object?>{
      'booking_number': 1004,
      'summary': '2 x Se7en',
      'total': 19.0,
      'date': '01/01/2026 09:05',
    });
  });

  test('database row converts back into a booking', () {
    final Map<String, Object?> row = booking.toMap();
    row['id'] = 7;
    final Booking restored = Booking.fromMap(row);
    expect(restored.id, 7);
    expect(restored.bookingNumber, 1004);
    expect(restored.summary, '2 x Se7en');
    expect(restored.total, 19.0);
    expect(restored.date, '01/01/2026 09:05');
    expect(restored.toMap(), row);
  });

  test('whole-number total becomes a double', () {
    final Map<String, Object?> row = booking.toMap();
    row['total'] = 19;
    expect(Booking.fromMap(row).total, isA<double>());
  });
}
