class HotelModel {
  final String id;
  final String name;
  final String city;
  final String imageUrl;
  final double rating;
  final int pricePerNight;

  const HotelModel({
    required this.id,
    required this.name,
    required this.city,
    required this.imageUrl,
    required this.rating,
    required this.pricePerNight,
  });
}
