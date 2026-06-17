import '../../../../core/constants/supermarket_assets.dart';
import '../../../../core/models/store_item.dart';

class SupermarketStore {
  const SupermarketStore({
    required this.store,
    required this.products,
  });

  final StoreItem store;
  final List<StoreProductItem> products;
}

const supermarketStores = <SupermarketStore>[
  SupermarketStore(
    store: StoreItem(
      id: '1',
      name: 'هايبر وان',
      distance: '2.9 كم',
      hours: '23:00 - 08:00',
      imageAsset: SupermarketAssets.hyperOne,
      coverAsset: SupermarketAssets.coverHyperOne,
      rating: 4.5,
    ),
    products: [
      StoreProductItem(
        id: 'sp1',
        name: 'طماطم',
        price: '15 جنيه',
        oldPrice: '20 جنيه',
        imageAsset: SupermarketAssets.productTomato,
        rating: 4.6,
        unitLabel: '1 كيلو',
        category: 'خضروات',
        description: 'طماطم طازجة من المزارع المحلية.',
      ),
      StoreProductItem(
        id: 'sp2',
        name: 'سمك بلطي',
        price: '120 جنيه',
        oldPrice: '150 جنيه',
        imageAsset: SupermarketAssets.productFish,
        rating: 4.4,
        unitLabel: '1 كيلو',
        category: 'أسماك',
        description: 'سمك بلطي طازج يومياً.',
      ),
      StoreProductItem(
        id: 'sp3',
        name: 'فلفل ألوان',
        price: '25 جنيه',
        oldPrice: '30 جنيه',
        imageAsset: SupermarketAssets.productPepper,
        rating: 4.3,
        unitLabel: '1 كيلو',
        category: 'خضروات',
        description: 'فلفل ألوان طازج.',
      ),
      StoreProductItem(
        id: 'sp4',
        name: 'لحم بقري',
        price: '280 جنيه',
        oldPrice: '320 جنيه',
        imageAsset: SupermarketAssets.productMeat,
        rating: 4.7,
        unitLabel: '1 كيلو',
        category: 'لحوم',
        description: 'لحم بقري طازج عالي الجودة.',
      ),
    ],
  ),
  SupermarketStore(
    store: StoreItem(
      id: '2',
      name: 'كازيون',
      distance: '1.6 كم',
      hours: '23:00 - 09:00',
      imageAsset: SupermarketAssets.kazyon,
      coverAsset: SupermarketAssets.coverKazyon,
      rating: 4.3,
    ),
    products: [
      StoreProductItem(
        id: 'sp5',
        name: 'طماطم',
        price: '14 جنيه',
        oldPrice: '18 جنيه',
        imageAsset: SupermarketAssets.productTomato,
        rating: 4.2,
        unitLabel: '1 كيلو',
        category: 'خضروات',
        description: 'طماطم طازجة.',
      ),
      StoreProductItem(
        id: 'sp6',
        name: 'لحم بقري',
        price: '270 جنيه',
        oldPrice: '',
        imageAsset: SupermarketAssets.productMeat,
        rating: 4.5,
        unitLabel: '1 كيلو',
        category: 'لحوم',
        description: 'لحم بقري طازج.',
      ),
    ],
  ),
  SupermarketStore(
    store: StoreItem(
      id: '3',
      name: 'ماركت بيم',
      distance: '3.1 كم',
      hours: '22:00 - 08:00',
      imageAsset: SupermarketAssets.marketBeam,
      coverAsset: SupermarketAssets.coverMarketBeam,
      rating: 4.1,
    ),
    products: [
      StoreProductItem(
        id: 'sp7',
        name: 'فلفل ألوان',
        price: '22 جنيه',
        oldPrice: '28 جنيه',
        imageAsset: SupermarketAssets.productPepper,
        rating: 4.0,
        unitLabel: '1 كيلو',
        category: 'خضروات',
        description: 'فلفل ألوان طازج.',
      ),
      StoreProductItem(
        id: 'sp8',
        name: 'سمك بلطي',
        price: '115 جنيه',
        oldPrice: '140 جنيه',
        imageAsset: SupermarketAssets.productFish,
        rating: 4.2,
        unitLabel: '1 كيلو',
        category: 'أسماك',
        description: 'سمك بلطي طازج.',
      ),
    ],
  ),
];

SupermarketStore findSupermarketStore(String id) {
  return supermarketStores.firstWhere(
    (item) => item.store.id == id,
    orElse: () => supermarketStores.first,
  );
}

StoreProductItem? findSupermarketProduct(String productId) {
  for (final store in supermarketStores) {
    for (final product in store.products) {
      if (product.id == productId) return product;
    }
  }
  return null;
}
