import 'package:flutter/material.dart';

import '../../core/utils/price_formatter.dart';
import '../../core/widgets/custom_button.dart';
import '../../models/package_model.dart';
import '../booking/booking_summary_screen.dart';

class PackageDetailsScreen extends StatelessWidget {
  final PackageModel package;

  const PackageDetailsScreen({super.key, required this.package});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Package Details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.network(package.imageUrl, height: 240, fit: BoxFit.cover),
          ),
          const SizedBox(height: 20),
          Text(
            package.title,
            style: const TextStyle(fontSize: 27, fontWeight: FontWeight.w800),
          ),
          Text('${package.days} Days • ${package.nights} Nights'),
          const SizedBox(height: 20),
          const Text('Package includes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          ...package.inclusions.map(
            (item) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(
                child: Icon(Icons.check, size: 18),
              ),
              title: Text(item),
            ),
          ),
          const SizedBox(height: 20),
          CustomButton(
            text: 'Continue • ${PriceFormatter.format(package.price)}',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BookingSummaryScreen(package: package),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
