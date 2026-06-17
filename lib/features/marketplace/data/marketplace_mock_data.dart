import '../../../../core/constants/marketplace_assets.dart';
import '../../../../core/models/store_item.dart';

const marketplaceProducts = <CatalogProduct>[
  CatalogProduct(
    id: 'mp1',
    name: 'دراجة نارية',
    price: '35,000 جنيه',
    oldPrice: '',
    imageAsset: MarketplaceAssets.motorcycle,
    rating: 4.5,
    location: 'القاهرة : مدينة نصر',
  ),
  CatalogProduct(
    id: 'mp2',
    name: 'آيفون 13 مستعمل',
    price: '15,000 جنيه',
    oldPrice: '18,000 جنيه',
    imageAsset: MarketplaceAssets.iphone13,
    rating: 4.3,
    location: 'القاهرة : مدينة نصر',
  ),
  CatalogProduct(
    id: 'mp3',
    name: 'كتب دراسية',
    price: '500 جنيه',
    oldPrice: '',
    imageAsset: MarketplaceAssets.books,
    rating: 4.7,
    location: 'القاهرة : مدينة نصر',
  ),
  CatalogProduct(
    id: 'mp4',
    name: 'كرسي مكتب',
    price: '1,700 جنيه',
    oldPrice: '2,000 جنيه',
    imageAsset: MarketplaceAssets.officeChair,
    rating: 4.2,
    location: 'القاهرة : مدينة نصر',
  ),
];

CatalogProduct findMarketplaceProduct(String id) {
  return marketplaceProducts.firstWhere(
    (product) => product.id == id,
    orElse: () => marketplaceProducts.first,
  );
}

StoreProductItem marketplaceProductToDetail(CatalogProduct product) {
  return StoreProductItem(
    id: product.id,
    name: product.name,
    price: product.price,
    oldPrice: product.oldPrice,
    imageAsset: product.imageAsset,
    rating: product.rating,
    description: 'منتج مستعمل بحالة جيدة. للتواصل مع البائع بعد الطلب.',
  );
}
