import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/app_constants.dart';
import '../data/neama_api_repository.dart';
import '../models/api_models.dart';
import '../models/catalog_models.dart';
import '../utils/catalog_mappers.dart';

class NearBranchesQuery {
  const NearBranchesQuery({
    required this.mainSectionId,
    this.search,
    this.sort,
    this.latitude = AppConstants.defaultLatitude,
    this.longitude = AppConstants.defaultLongitude,
  });

  final int mainSectionId;
  final String? search;
  final String? sort;
  final double latitude;
  final double longitude;

  @override
  bool operator ==(Object other) {
    return other is NearBranchesQuery &&
        other.mainSectionId == mainSectionId &&
        other.search == search &&
        other.sort == sort &&
        other.latitude == latitude &&
        other.longitude == longitude;
  }

  @override
  int get hashCode => Object.hash(
        mainSectionId,
        search,
        sort,
        latitude,
        longitude,
      );
}

final mainSectionsProvider = FutureProvider.autoDispose<List<MainSectionModel>>(
  (ref) => ref.watch(neamaApiRepositoryProvider).getMainSections(),
);

final nearBranchesProvider =
    FutureProvider.autoDispose.family<List<BranchModel>, NearBranchesQuery>(
  (ref, query) {
    return ref.watch(neamaApiRepositoryProvider).getNearBranches(
          mainSectionId: query.mainSectionId,
          latitude: query.latitude,
          longitude: query.longitude,
          search: query.search,
          sort: query.sort,
        );
  },
);

final branchProvider =
    FutureProvider.autoDispose.family<BranchModel, int>((ref, id) {
  return ref.watch(neamaApiRepositoryProvider).getBranch(id);
});

final branchItemsProvider =
    FutureProvider.autoDispose.family<List<ItemModel>, int>((ref, branchId) {
  return ref.watch(neamaApiRepositoryProvider).getBranchItems(branchId);
});

final itemProvider = FutureProvider.autoDispose.family<ItemModel, int>((ref, id) {
  return ref.watch(neamaApiRepositoryProvider).getItem(id);
});

final reviewStoriesProvider =
    FutureProvider.autoDispose<List<ReviewStoryModel>>((ref) {
  return ref.watch(neamaApiRepositoryProvider).getReviewStories();
});

final branchReviewsProvider =
    FutureProvider.autoDispose.family<List<BranchReviewModel>, int>(
  (ref, branchId) {
    return ref.watch(neamaApiRepositoryProvider).getBranchReviews(branchId);
  },
);

final marketplaceProductsProvider = FutureProvider.autoDispose
    .family<PagedResult<MarketplaceProductModel>, String?>((ref, search) {
  return ref.watch(neamaApiRepositoryProvider).getUserMarket(search: search);
});

final marketplaceProductProvider =
    FutureProvider.autoDispose.family<MarketplaceProductModel, int>((ref, id) {
  return ref.watch(neamaApiRepositoryProvider).getUserMarketProduct(id);
});

final basketProvider = FutureProvider.autoDispose<BasketModel>((ref) {
  return ref.watch(neamaApiRepositoryProvider).getBasket();
});

final ordersProvider = FutureProvider.autoDispose<List<OrderApiModel>>((ref) {
  return ref.watch(neamaApiRepositoryProvider).getOrders();
});

final orderProvider =
    FutureProvider.autoDispose.family<OrderApiModel, int>((ref, id) {
  return ref.watch(neamaApiRepositoryProvider).getOrder(id);
});

final deliveryMethodsProvider =
    FutureProvider.autoDispose<List<DeliveryMethodModel>>((ref) {
  return ref.watch(neamaApiRepositoryProvider).getDeliveryMethods();
});

final profileInfoProvider =
    FutureProvider.autoDispose<UserProfileModel>((ref) {
  return ref.watch(neamaApiRepositoryProvider).getUserInfo();
});

final impactStatsProvider =
    FutureProvider.autoDispose<ImpactStatsModel>((ref) {
  return ref.watch(neamaApiRepositoryProvider).getImpactStats();
});

final addressesProvider =
    FutureProvider.autoDispose<List<AddressApiModel>>((ref) {
  return ref.watch(neamaApiRepositoryProvider).getAddresses();
});

final favoritesProvider =
    FutureProvider.autoDispose.family<List<FavoriteBranchModel>, String?>(
  (ref, search) {
    return ref.watch(neamaApiRepositoryProvider).getFavorites(search: search);
  },
);

int mainSectionIdForCategory(
  List<MainSectionModel> sections,
  String categoryKey,
) {
  if (sections.isEmpty) {
    return CatalogMappers.defaultMainSectionId(categoryKey);
  }

  String? keyword;
  switch (categoryKey) {
    case 'restaurants':
      keyword = 'مطع';
    case 'supermarket':
      keyword = 'سوبر';
    case 'beauty':
      keyword = 'جمال';
    default:
      keyword = null;
  }

  if (keyword != null) {
    for (final section in sections) {
      if (section.name.contains(keyword)) return section.id;
    }
  }

  final fallbackIndex = switch (categoryKey) {
    'restaurants' => 0,
    'supermarket' => 1,
    'beauty' => 2,
    _ => 0,
  };

  if (fallbackIndex < sections.length) {
    return sections[fallbackIndex].id;
  }

  return sections.first.id;
}
