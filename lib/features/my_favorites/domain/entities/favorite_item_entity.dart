class FavoriteItemEntity {
  final String id;
  final String title;
  final String subtitle;
  final String? imageUrl;
  final double? price;
  final String? currency;
  final double? rating;
  final bool isFavorite;

  const FavoriteItemEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    this.imageUrl,
    this.price,
    this.currency,
    this.rating,
    this.isFavorite = true,
  });
}
