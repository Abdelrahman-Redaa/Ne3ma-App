import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../models/catalog_models.dart';
import '../models/store_item.dart';
import '../utils/json_parser.dart';

class CatalogMappers {
  CatalogMappers._();

  static StoreItem branchToStoreItem(BranchModel branch) {
    return StoreItem(
      id: branch.id.toString(),
      name: branch.name,
      distance: branch.distanceLabel,
      hours: branch.hoursLabel,
      imageAsset: branch.logoUrl ?? '',
      coverAsset: branch.coverUrl ?? branch.logoUrl ?? '',
      rating: branch.rate ?? 4.5,
    );
  }

  static StoreProductItem itemToStoreProduct(ItemModel item) {
    return StoreProductItem(
      id: item.id.toString(),
      name: item.name,
      price: item.priceLabel,
      oldPrice: item.oldPriceLabel,
      imageAsset: item.imageUrl ?? '',
      rating: 4.5,
      description: item.description,
      category: item.categoryName,
    );
  }

  static String? branchSortFromFilter(String filterId) {
    return switch (filterId) {
      'nearest' => 'location',
      'top_rated' => 'rate',
      _ => null,
    };
  }

  static int defaultMainSectionId(String categoryKey) {
    return switch (categoryKey) {
      'restaurants' => 1,
      'supermarket' => 2,
      'beauty' => 3,
      _ => 1,
    };
  }

  static ({double lat, double lng}) defaultLocation() => (
        lat: AppConstants.defaultLatitude,
        lng: AppConstants.defaultLongitude,
      );
}

IconData sectionIcon(String name) {
  final normalized = name.toLowerCase();
  if (normalized.contains('مطع') || normalized.contains('restaurant')) {
    return Icons.restaurant_outlined;
  }
  if (normalized.contains('سوبر') || normalized.contains('market')) {
    return Icons.local_grocery_store_outlined;
  }
  if (normalized.contains('جمال') || normalized.contains('عناية')) {
    return Icons.spa_outlined;
  }
  return Icons.storefront_outlined;
}
