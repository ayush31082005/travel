import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/destination_card.dart';
import '../../core/widgets/empty_widget.dart';
import '../../providers/destination_provider.dart';
import '../../providers/favorite_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ids = context.watch<FavoriteProvider>().ids;
    final items = context
        .watch<DestinationProvider>()
        .destinations
        .where((item) => ids.contains(item.id))
        .toList();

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
                    'Favorites',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const EmptyWidget(
                    title: 'No favorites yet',
                    subtitle: 'Tap the heart icon to save a destination.',
                    icon: Icons.favorite_border,
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 10, 4, 20),
                    itemCount: items.length,
                    itemBuilder: (_, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: DestinationCard(destination: items[index]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
