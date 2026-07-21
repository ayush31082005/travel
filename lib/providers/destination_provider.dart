import 'package:flutter/material.dart';

import '../app/app_images.dart';
import '../models/destination_model.dart';
import '../models/hotel_model.dart';
import '../models/package_model.dart';

class DestinationProvider extends ChangeNotifier {
  final List<DestinationModel> destinations = const [
    DestinationModel(
      id: '1',
      name: 'Paris',
      country: 'France',
      imageUrl: AppImages.paris,
      description:
          'Romantic streets, iconic monuments, beautiful cafés and world-class museums.',
      rating: 4.9,
      startingPrice: 89999,
    ),
    DestinationModel(
      id: '2',
      name: 'Bali',
      country: 'Indonesia',
      imageUrl: AppImages.bali,
      description:
          'Peaceful beaches, tropical forests, temples and unforgettable sunsets.',
      rating: 4.8,
      startingPrice: 55999,
    ),
    DestinationModel(
      id: '3',
      name: 'Dubai',
      country: 'UAE',
      imageUrl: AppImages.dubai,
      description:
          'Luxury shopping, futuristic architecture, desert adventures and beaches.',
      rating: 4.7,
      startingPrice: 64999,
    ),
    DestinationModel(
      id: '4',
      name: 'Manali',
      country: 'India',
      imageUrl: AppImages.mountains,
      description:
          'Snow-covered mountains, scenic valleys, adventure sports and calm weather.',
      rating: 4.6,
      startingPrice: 15999,
    ),
  ];

  final List<PackageModel> packages = const [
    PackageModel(
      id: 'p1',
      destinationId: '1',
      title: 'Paris Romantic Escape',
      days: 5,
      nights: 4,
      price: 89999,
      imageUrl: AppImages.paris,
      inclusions: ['Hotel', 'Breakfast', 'Airport transfer', 'City tour'],
    ),
    PackageModel(
      id: 'p2',
      destinationId: '2',
      title: 'Bali Island Adventure',
      days: 6,
      nights: 5,
      price: 55999,
      imageUrl: AppImages.bali,
      inclusions: ['Resort', 'Breakfast', 'Temple tour', 'Water sports'],
    ),
    PackageModel(
      id: 'p3',
      destinationId: '3',
      title: 'Dubai Luxury Week',
      days: 5,
      nights: 4,
      price: 64999,
      imageUrl: AppImages.dubai,
      inclusions: ['Hotel', 'Desert safari', 'Burj Khalifa', 'Transfers'],
    ),
  ];

  final List<HotelModel> hotels = const [
    HotelModel(
      id: 'h1',
      name: 'Sunrise Grand Resort',
      city: 'Bali',
      imageUrl: AppImages.hotel,
      rating: 4.8,
      pricePerNight: 6999,
    ),
    HotelModel(
      id: 'h2',
      name: 'Golden Stay Palace',
      city: 'Dubai',
      imageUrl: AppImages.dubai,
      rating: 4.7,
      pricePerNight: 8999,
    ),
  ];

  List<DestinationModel> search(String query) {
    final value = query.toLowerCase().trim();
    if (value.isEmpty) return destinations;
    return destinations
        .where(
          (item) =>
              item.name.toLowerCase().contains(value) ||
              item.country.toLowerCase().contains(value),
        )
        .toList();
  }
}
