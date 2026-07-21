class BookingModel {
  final String id;
  final String title;
  final DateTime date;
  final int travellers;
  final int amount;
  final String status;

  const BookingModel({
    required this.id,
    required this.title,
    required this.date,
    required this.travellers,
    required this.amount,
    required this.status,
  });
}
