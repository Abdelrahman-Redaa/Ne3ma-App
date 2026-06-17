import '../../../../core/constants/restaurant_assets.dart';

class RestaurantItem {
  const RestaurantItem({
    required this.id,
    required this.name,
    required this.distance,
    required this.hours,
    required this.imageAsset,
    required this.coverAsset,
    this.rating = 4.5,
    this.reviewsCount = 100,
    this.products = const [],
  });

  final String id;
  final String name;
  final String distance;
  final String hours;
  final String imageAsset;
  final String coverAsset;
  final double rating;
  final int reviewsCount;
  final List<RestaurantProduct> products;
}

class RestaurantProduct {
  const RestaurantProduct({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.oldPrice,
    required this.categoryName,
  });

  final String id;
  final String name;
  final String description;
  final String price;
  final String oldPrice;
  final String categoryName;
}

const restaurantItems = <RestaurantItem>[
  RestaurantItem(
    id: '1',
    name: 'ماكدونالز',
    distance: '1.2 كم',
    hours: '23:00 - 11:00',
    imageAsset: RestaurantAssets.mcdonalds,
    coverAsset: RestaurantAssets.coverMcdonalds,
    rating: 4.6,
    reviewsCount: 240,
    products: [
      RestaurantProduct(
        id: 'p1',
        name: 'برجر كلاسيك',
        description: 'برجر لحم بقري مع خس وطماطم وصوص خاص',
        price: '125 جنيه',
        oldPrice: '250 جنيه',
        categoryName: 'برجر',
      ),
      RestaurantProduct(
        id: 'p2',
        name: 'برجر تشيز',
        description: 'برجر لحم مع جبنة شيدر ذائبة',
        price: '150 جنيه',
        oldPrice: '300 جنيه',
        categoryName: 'برجر',
      ),
    ],
  ),
  RestaurantItem(
    id: '2',
    name: 'حلواني العبد',
    distance: '1.4 كم',
    hours: '23:00 - 10:00',
    imageAsset: RestaurantAssets.halawanyElabd,
    coverAsset: RestaurantAssets.coverHalawanyElabd,
    rating: 4.8,
    reviewsCount: 180,
    products: [
      RestaurantProduct(
        id: 'p3',
        name: 'كنافة',
        description: 'كنافة بالقشطة الطازجة',
        price: '80 جنيه',
        oldPrice: '120 جنيه',
        categoryName: 'حلويات',
      ),
    ],
  ),
  RestaurantItem(
    id: '3',
    name: 'كنتاكي',
    distance: '2.6 كم',
    hours: '23:00 - 10:00',
    imageAsset: RestaurantAssets.kfc,
    coverAsset: RestaurantAssets.coverKfc,
    rating: 4.4,
    reviewsCount: 310,
    products: [
      RestaurantProduct(
        id: 'p4',
        name: 'برجر هاليبينو',
        description: 'برجر لحم مع جبنة شيدر ذائبة',
        price: '200 جنيه',
        oldPrice: '400 جنيه',
        categoryName: 'برجر',
      ),
    ],
  ),
];
