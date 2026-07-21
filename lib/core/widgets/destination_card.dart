import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/destination_model.dart';
import '../../providers/favorite_provider.dart';
import '../../screens/explore/destination_details_screen.dart';
import '../utils/price_formatter.dart';
import 'rating_widget.dart';

class DestinationCard extends StatelessWidget {
  final DestinationModel destination;
  final bool heroEnabled;

  const DestinationCard({
    super.key,
    required this.destination,
    this.heroEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final favorite = context.watch<FavoriteProvider>();
    final image = Image.network(
      destination.imageUrl,
      width: double.infinity,
      fit: BoxFit.cover,
    );
    final heroImage = heroEnabled
        ? Hero(tag: 'destination-${destination.id}', child: image)
        : image;

    Widget imageSection() => Stack(
          fit: StackFit.expand,
          children: [
            heroImage,
            Positioned(
              left: 12,
              top: 12,
              child: RatingWidget(rating: destination.rating),
            ),
            Positioned(
              right: 12,
              top: 12,
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(.9),
                child: IconButton(
                  onPressed: () => favorite.toggle(destination.id),
                  icon: Icon(
                    favorite.contains(destination.id)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.red,
                  ),
                ),
              ),
            ),
          ],
        );

    return LayoutBuilder(
      builder: (context, constraints) {
        final hasBoundedHeight = constraints.maxHeight.isFinite;
        final contentPadding =
            hasBoundedHeight && constraints.maxHeight < 280 ? 14.0 : 16.0;

        return GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DestinationDetailsScreen(destination: destination),
            ),
          ),
          child: Container(
            width: 260,
            height: hasBoundedHeight ? constraints.maxHeight : null,
            margin: const EdgeInsets.only(right: 16),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 18,
                  offset: Offset(0, 8),
                  color: Color(0x14000000),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (hasBoundedHeight)
                  Expanded(child: imageSection())
                else
                  SizedBox(height: 165, child: imageSection()),
                Padding(
                  padding: EdgeInsets.all(contentPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        destination.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        destination.country,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'From ${PriceFormatter.format(destination.startingPrice)}',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
