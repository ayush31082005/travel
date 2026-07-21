import 'package:flutter/material.dart';

import '../../models/package_model.dart';
import '../../screens/explore/package_details_screen.dart';
import '../utils/price_formatter.dart';

class PackageCard extends StatelessWidget {
  final PackageModel package;

  const PackageCard({super.key, required this.package});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PackageDetailsScreen(package: package),
        ),
      ),
      contentPadding: const EdgeInsets.all(12),
      tileColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.network(
          package.imageUrl,
          width: 82,
          height: 82,
          fit: BoxFit.cover,
        ),
      ),
      title: Text(
        package.title,
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
      subtitle: Text('${package.days} Days • ${package.nights} Nights'),
      trailing: Text(
        PriceFormatter.format(package.price),
        style: const TextStyle(fontWeight: FontWeight.w700),
      ),
    );
  }
}
