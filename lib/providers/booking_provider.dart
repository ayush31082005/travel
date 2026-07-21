import 'package:flutter/material.dart';

import '../models/booking_model.dart';

class BookingProvider extends ChangeNotifier {
  final List<BookingModel> bookings = [
    BookingModel(
      id: 'b1',
      title: 'Manali Adventure',
      date: DateTime.now().add(const Duration(days: 18)),
      travellers: 2,
      amount: 31998,
      status: 'Confirmed',
    ),
  ];

  void addBooking(BookingModel booking) {
    bookings.insert(0, booking);
    notifyListeners();
  }
}
