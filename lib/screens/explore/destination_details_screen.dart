import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/utils/price_formatter.dart';
import '../../core/widgets/custom_button.dart';
import '../../models/destination_model.dart';
import '../../providers/destination_provider.dart';
import '../../providers/favorite_provider.dart';
import 'package_details_screen.dart';

class DestinationDetailsScreen extends StatelessWidget {
  final DestinationModel destination;

  const DestinationDetailsScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    final favorite = context.watch<FavoriteProvider>();
    final packages = context
        .watch<DestinationProvider>()
        .packages
        .where((item) => item.destinationId == destination.id)
        .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 330,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'destination-${destination.id}',
                child: Image.network(
                  destination.imageUrl,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            actions: [
              IconButton.filled(
                onPressed: () => favorite.toggle(destination.id),
                icon: Icon(
                  favorite.contains(destination.id)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.red,
                ),
              ),
              const SizedBox(width: 12),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.all(22),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  '${destination.name}, ${destination.country}',
                  style: const TextStyle(
                    fontSize: 29,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber),
                    Text(' ${destination.rating}  •  Popular destination'),
                  ],
                ),
                const SizedBox(height: 18),
                Text(destination.description,
                    style: const TextStyle(fontSize: 16, height: 1.6)),
                const SizedBox(height: 24),
                const Text(
                  'Available packages',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                if (packages.isEmpty)
                  const Text('Packages will be available soon.')
                else
                  ...packages.map(
                    (item) => Card(
                      child: ListTile(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PackageDetailsScreen(package: item),
                          ),
                        ),
                        title: Text(item.title),
                        subtitle:
                            Text('${item.days} Days • ${item.nights} Nights'),
                        trailing: Text(PriceFormatter.format(item.price)),
                      ),
                    ),
                  ),
                const SizedBox(height: 24),
                CustomButton(
                  text:
                      'Book from ${PriceFormatter.format(destination.startingPrice)}',
                  icon: Icons.arrow_forward,
                  onPressed: packages.isEmpty
                      ? null
                      : () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  PackageDetailsScreen(package: packages.first),
                            ),
                          ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
