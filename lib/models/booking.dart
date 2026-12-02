class Booking {
  final int? id;
  final int bookingNumber;
  final String summary;
  final double total;
  final String date;

  const Booking({
    this.id,
    required this.bookingNumber,
    required this.summary,
    required this.total,
    required this.date,
  });

  factory Booking.fromMap(Map<String, Object?> map) {
    final num total = map['total'] as num;
    return Booking(
      id: map['id'] as int?,
      bookingNumber: map['booking_number'] as int,
      summary: map['summary'] as String,
      total: total.toDouble(),
      date: map['date'] as String,
    );
  }

  Map<String, Object?> toMap() {
    final Map<String, Object?> data = <String, Object?>{
      'booking_number': bookingNumber,
      'summary': summary,
      'total': total,
      'date': date,
    };
    if (id != null) {
      data['id'] = id;
    }
    return data;
  }
}
