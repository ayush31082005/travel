class PackageModel {
  final String id;
  final String destinationId;
  final String title;
  final int days;
  final int nights;
  final int price;
  final String imageUrl;
  final List<String> inclusions;

  const PackageModel({
    required this.id,
    required this.destinationId,
    required this.title,
    required this.days,
    required this.nights,
    required this.price,
    required this.imageUrl,
    required this.inclusions,
  });
}
