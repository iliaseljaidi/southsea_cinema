import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/database/cinema_db.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Booking buildBooking(int number) {
  return Booking(
    bookingNumber: number,
    summary: '1 x Se7en',
    total: 9.5,
    date: '01/01/2026 10:00',
  );
}

void main() {
  setUp(() async {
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

  test('saves a booking and reads it back', () async {
    final int id =
        await CinemaDatabase.instance.insertBooking(buildBooking(1001));
    final List<Booking> all = await CinemaDatabase.instance.getAllBookings();
    expect(all.length, 1);
    expect(all.first.id, id);
    expect(all.first.total, 9.5);
  });

  test('returns highest booking number first', () async {
    await CinemaDatabase.instance.insertBooking(buildBooking(1001));
    await CinemaDatabase.instance.insertBooking(buildBooking(1003));
    await CinemaDatabase.instance.insertBooking(buildBooking(1002));
    final List<Booking> all = await CinemaDatabase.instance.getAllBookings();
    expect(all[0].bookingNumber, 1003);
    expect(all[1].bookingNumber, 1002);
    expect(all[2].bookingNumber, 1001);
  });

  test('calculates the next booking number', () async {
    expect(await CinemaDatabase.instance.getNextBookingNumber(), 1001);
    await CinemaDatabase.instance.insertBooking(buildBooking(1005));
    expect(await CinemaDatabase.instance.getNextBookingNumber(), 1006);
  });
}
