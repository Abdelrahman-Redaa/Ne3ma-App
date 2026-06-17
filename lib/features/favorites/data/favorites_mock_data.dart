import '../../../../core/constants/beauty_assets.dart';
import '../../../../core/constants/restaurant_assets.dart';
import '../../../../core/constants/supermarket_assets.dart';

class FavoriteItem {
  const FavoriteItem({
    required this.id,
    required this.name,
    required this.category,
    required this.distance,
    required this.imageAsset,
    required this.rating,
  });

  final String id;
  final String name;
  final String category;
  final String distance;
  final String imageAsset;
  final double rating;
}

const favoriteItems = <FavoriteItem>[
  FavoriteItem(
    id: 'f1',
    name: 'ماكدونالز',
    category: 'مطاعم',
    distance: '1.2 كم',
    imageAsset: RestaurantAssets.mcdonalds,
    rating: 4.6,
  ),
  FavoriteItem(
    id: 'f2',
    name: 'حلواني العبد',
    category: 'مطاعم',
    distance: '1.4 كم',
    imageAsset: RestaurantAssets.halawanyElabd,
    rating: 4.8,
  ),
  FavoriteItem(
    id: 'f3',
    name: 'هايبر وان',
    category: 'سوبر ماركت',
    distance: '2.9 كم',
    imageAsset: SupermarketAssets.hyperOne,
    rating: 4.5,
  ),
  FavoriteItem(
    id: 'f4',
    name: 'صيدليات العزبي',
    category: 'عناية وجمال',
    distance: '2.3 كم',
    imageAsset: BeautyAssets.elEzaby,
    rating: 4.7,
  ),
];
