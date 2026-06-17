import '../../../../core/constants/beauty_assets.dart';
import '../../../../core/models/store_item.dart';

class BeautyStore {
  const BeautyStore({
    required this.store,
    required this.products,
  });

  final StoreItem store;
  final List<StoreProductItem> products;
}

const beautyStores = <BeautyStore>[
  BeautyStore(
    store: StoreItem(
      id: '1',
      name: 'عناية',
      distance: '2.2 كم',
      hours: '22:00 - 10:00',
      imageAsset: BeautyAssets.enaya,
      coverAsset: BeautyAssets.coverEnaya,
      rating: 4.6,
    ),
    products: [
      StoreProductItem(
        id: 'bp1',
        name: 'سيروم فيتامين سي',
        price: '350 جنيه',
        oldPrice: '450 جنيه',
        imageAsset: BeautyAssets.productVitaminC,
        rating: 4.8,
        category: 'بشرة',
        description: 'سيروم فيتامين سي لتفتيح البشرة وتوحيد اللون.',
      ),
      StoreProductItem(
        id: 'bp2',
        name: 'مرطب يومي',
        price: '220 جنيه',
        oldPrice: '280 جنيه',
        imageAsset: BeautyAssets.productMoisturizer,
        rating: 4.5,
        category: 'بشرة',
        description: 'مرطب يومي للبشرة الجافة والمختلطة.',
      ),
    ],
  ),
  BeautyStore(
    store: StoreItem(
      id: '2',
      name: 'صيدليات العزبي',
      distance: '2.3 كم',
      hours: '24 ساعة',
      imageAsset: BeautyAssets.elEzaby,
      coverAsset: BeautyAssets.coverElEzaby,
      rating: 4.7,
    ),
    products: [
      StoreProductItem(
        id: 'bp3',
        name: 'قناع طين',
        price: '180 جنيه',
        oldPrice: '220 جنيه',
        imageAsset: BeautyAssets.productClayMask,
        rating: 4.4,
        category: 'بشرة',
        description: 'قناع طين لتنظيف المسام بعمق.',
      ),
      StoreProductItem(
        id: 'bp4',
        name: 'شامبو للشعر',
        price: '150 جنيه',
        oldPrice: '',
        imageAsset: BeautyAssets.productShampoo,
        rating: 4.3,
        category: 'شعر',
        description: 'شامبو لتقوية الشعر وتقليل التساقط.',
      ),
    ],
  ),
  BeautyStore(
    store: StoreItem(
      id: '3',
      name: 'فيونكا',
      distance: '3.9 كم',
      hours: '21:00 - 11:00',
      imageAsset: BeautyAssets.fionka,
      coverAsset: BeautyAssets.coverFionka,
      rating: 4.2,
    ),
    products: [
      StoreProductItem(
        id: 'bp5',
        name: 'سيروم فيتامين سي',
        price: '320 جنيه',
        oldPrice: '400 جنيه',
        imageAsset: BeautyAssets.productVitaminC,
        rating: 4.1,
        category: 'بشرة',
        description: 'سيروم فيتامين سي مركز.',
      ),
      StoreProductItem(
        id: 'bp6',
        name: 'مرطب يومي',
        price: '200 جنيه',
        oldPrice: '250 جنيه',
        imageAsset: BeautyAssets.productMoisturizer,
        rating: 4.0,
        category: 'مكياج',
        description: 'مرطب خفيف قبل المكياج.',
      ),
    ],
  ),
];

BeautyStore findBeautyStore(String id) {
  return beautyStores.firstWhere(
    (item) => item.store.id == id,
    orElse: () => beautyStores.first,
  );
}

StoreProductItem? findBeautyProduct(String productId) {
  for (final store in beautyStores) {
    for (final product in store.products) {
      if (product.id == productId) return product;
    }
  }
  return null;
}
