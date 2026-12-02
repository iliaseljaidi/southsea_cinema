import 'package:path/path.dart';
import 'package:southsea_cinema/models/booking.dart';
import 'package:sqflite/sqflite.dart';

class CinemaDatabase {
  CinemaDatabase._internal();

  static final CinemaDatabase instance = CinemaDatabase._internal();
  static Database? _database;

  void setDatabase(Database? db) {
    _database = db;
  }

  Future<Database> get database async {
    final Database? cached = _database;
    if (cached != null) {
      return cached;
    }
    final String folder = await getDatabasesPath();
    final Database db = await openDatabase(
      join(folder, 'cinema_data.db'),
      version: 1,
      onCreate: _createDB,
    );
    _database = db;
    return db;
  }

  Future<void> createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS bookings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        booking_number INTEGER NOT NULL,
        summary TEXT NOT NULL,
        total REAL NOT NULL,
        date TEXT NOT NULL
      )
    ''');
  }

  Future<void> _createDB(Database db, int version) async {
    await createTables(db, version);
    await db.insert('bookings', <String, Object?>{
      'booking_number': 1001,
      'summary': '2 x Se7en',
      'total': 19.00,
      'date': '11/09/2026 20:00',
    });
    await db.insert('bookings', <String, Object?>{
      'booking_number': 1002,
      'summary': '1 x Inception',
      'total': 10.00,
      'date': '19/09/2026 18:30',
    });
  }

  Future<int> insertBooking(Booking booking) async {
    final Database db = await database;
    return db.insert('bookings', booking.toMap());
  }

  Future<List<Booking>> getAllBookings() async {
    final Database db = await database;
    final List<Map<String, Object?>> rows = await db.query(
      'bookings',
      orderBy: 'booking_number DESC',
    );
    final List<Booking> bookings = [];
    for (final Map<String, Object?> row in rows) {
      bookings.add(Booking.fromMap(row));
    }
    return bookings;
  }

  Future<int> getNextBookingNumber() async {
    final Database db = await database;
    final List<Map<String, Object?>> rows = await db.rawQuery(
      'SELECT MAX(booking_number) AS max_num FROM bookings',
    );
    final Object? max = rows.first['max_num'];
    if (max == null) {
      return 1001;
    }
    return (max as int) + 1;
  }

  Future<void> close() async {
    final Database? cached = _database;
    if (cached != null) {
      await cached.close();
      _database = null;
    }
  }
}
