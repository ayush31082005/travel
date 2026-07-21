import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/date_helper.dart';
import '../../core/utils/price_formatter.dart';
import '../../core/widgets/empty_widget.dart';
import '../../providers/booking_provider.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = context.watch<BookingProvider>().bookings;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 18, 20, 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'My Bookings',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: bookings.isEmpty
                ? const EmptyWidget(
                    title: 'No bookings',
                    subtitle: 'Your upcoming trips will appear here.',
                    icon: Icons.luggage_outlined,
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: bookings.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (_, index) {
                      final booking = bookings[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      booking.title,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  Chip(label: Text(booking.status)),
                                ],
                              ),
                              Text(DateHelper.format(booking.date)),
                              Text('${booking.travellers} travellers'),
                              const SizedBox(height: 8),
                              Text(
                                PriceFormatter.format(booking.amount),
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
