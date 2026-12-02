import '../../../home/data/models/home_item_model.dart';

abstract class FavoritesLocalDataSource {
  Future<List<HomeItemModel>> getFavorites();
  Future<List<HomeItemModel>> removeFavorite(String id);
  Future<List<HomeItemModel>> clearFavorites();
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  final List<HomeItemModel> _items = [
    const HomeItemModel(
      id: 'fav-1',
      title: 'إقامة فندقية وسط المدينة',
      subtitle: 'الرياض • إلغاء مجاني حتى 24 ساعة',
      price: 450,
      currency: 'SAR',
    ),
    const HomeItemModel(
      id: 'fav-2',
      title: 'رحلة طيران مباشرة',
      subtitle: 'الرياض ← دبي • درجة اقتصادية',
      price: 920,
      currency: 'SAR',
    ),
  ];

  @override
  Future<List<HomeItemModel>> getFavorites() async => List.unmodifiable(_items);

  @override
  Future<List<HomeItemModel>> removeFavorite(String id) async {
    _items.removeWhere((item) => item.id == id);
    return List.unmodifiable(_items);
  }

  @override
  Future<List<HomeItemModel>> clearFavorites() async {
    _items.clear();
    return const [];
  }
}