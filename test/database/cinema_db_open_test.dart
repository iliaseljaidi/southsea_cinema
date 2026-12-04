import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/database/cinema_db.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  late Directory folder;

  setUp(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
    folder = await Directory.systemTemp.createTemp('cinema_test');
    await databaseFactory.setDatabasesPath(folder.path);
    CinemaDatabase.instance.setDatabase(null);
  });

  tearDown(() async {
    await CinemaDatabase.instance.close();
    await folder.delete(recursive: true);
  });

  test('a new database starts with two sample bookings', () async {
    final List<Booking> all = await CinemaDatabase.instance.getAllBookings();

    expect(all.length, 2);
    expect(all.first.bookingNumber, 1002);
    expect(all.last.bookingNumber, 1001);
    expect(await CinemaDatabase.instance.getNextBookingNumber(), 1003);
  });
}
