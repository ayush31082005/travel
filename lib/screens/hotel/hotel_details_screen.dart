import 'package:flutter/material.dart';

import '../../core/utils/price_formatter.dart';
import '../../core/widgets/custom_button.dart';
import '../../models/hotel_model.dart';

class HotelDetailsScreen extends StatelessWidget {
  final HotelModel hotel;

  const HotelDetailsScreen({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hotel Details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.network(hotel.imageUrl, height: 260, fit: BoxFit.cover),
          ),
          const SizedBox(height: 20),
          Text(hotel.name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
          Text('${hotel.city} • ⭐ ${hotel.rating}'),
          const SizedBox(height: 16),
          const Text(
            'Modern rooms, breakfast, Wi-Fi, pool access and airport assistance.',
            style: TextStyle(height: 1.6),
          ),
          const SizedBox(height: 24),
          CustomButton(
            text: 'Book for ${PriceFormatter.format(hotel.pricePerNight)}/night',
            onPressed: () => showDialog<void>(
              context: context,
              builder: (_) => const AlertDialog(
                title: Text('Hotel selected'),
                content: Text(
                    'Connect this screen with your backend booking API later.'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
