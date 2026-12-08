import '../../domain/entities/favorite_item_entity.dart';

class FavoriteItemModel extends FavoriteItemEntity {
  const FavoriteItemModel({
    required super.id,
    required super.title,
    required super.subtitle,
    super.imageUrl,
    super.price,
    super.currency,
    super.rating,
    super.isFavorite = true,
  });

  factory FavoriteItemModel.fromJson(Map<String, dynamic> json) {
    final rawPrice = json['price'] ?? json['totalPrice'] ?? json['amount'];
    double? parsedPrice;
    if (rawPrice is num) {
      parsedPrice = rawPrice.toDouble();
    } else if (rawPrice != null) {
      parsedPrice = double.tryParse(rawPrice.toString());
    }

    final rawRating = json['rating'] ?? json['rate'] ?? json['stars'];
    double? parsedRating;
    if (rawRating is num) {
      parsedRating = rawRating.toDouble();
    } else if (rawRating != null) {
      parsedRating = double.tryParse(rawRating.toString());
    }

    final rawIsFavorite = json['isFavorite'] ?? json['isFav'];
    final parsedIsFavorite = rawIsFavorite is bool ? rawIsFavorite : true;

    return FavoriteItemModel(
      id: (json['id'] ?? json['itemId'] ?? json['favoriteId'] ?? '').toString(),
      title: (json['title'] ?? json['name'] ?? json['serviceName'] ?? '')
          .toString(),
      subtitle: (json['subtitle'] ?? json['description'] ?? json['city'] ?? '')
          .toString(),
      imageUrl: (json['imageUrl'] ?? json['image'] ?? json['thumbnailUrl'])
          ?.toString(),
      price: parsedPrice,
      currency: (json['currency'] ?? json['currencyCode'])?.toString(),
      rating: parsedRating,
      isFavorite: parsedIsFavorite,
    );
  }
}
