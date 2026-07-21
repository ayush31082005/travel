import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/hotel_card.dart';
import '../../providers/destination_provider.dart';

class HotelListScreen extends StatelessWidget {
  const HotelListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hotels = context.watch<DestinationProvider>().hotels;
    return Scaffold(
      appBar: AppBar(title: const Text('Hotels')),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: hotels.length,
        itemBuilder: (_, index) => HotelCard(hotel: hotels[index]),
      ),
    );
  }
}
