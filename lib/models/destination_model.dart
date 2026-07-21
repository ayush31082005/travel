class DestinationModel {
  final String id;
  final String name;
  final String country;
  final String imageUrl;
  final String description;
  final double rating;
  final int startingPrice;

  const DestinationModel({
    required this.id,
    required this.name,
    required this.country,
    required this.imageUrl,
    required this.description,
    required this.rating,
    required this.startingPrice,
  });
}
