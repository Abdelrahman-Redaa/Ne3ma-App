import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants/api_endpoints.dart';
import '../constants/app_constants.dart';
import '../models/api_models.dart';
import '../models/catalog_models.dart';
import '../network/api_client.dart';
import '../network/token_storage.dart';
import '../utils/json_parser.dart';

final neamaApiRepositoryProvider = Provider<NeamaApiRepository>((ref) {
  return NeamaApiRepository(
    ref.watch(apiClientProvider),
    ref.watch(tokenStorageProvider),
  );
});

class NeamaApiRepository {
  NeamaApiRepository(this._apiClient, this._tokenStorage);

  final ApiClient _apiClient;
  final TokenStorage _tokenStorage;

  Future<String> _basketId() async {
    final user = await _tokenStorage.getUserInfo();
    final email = user['email'];
    if (email != null && email.isNotEmpty) {
      return AppConstants.basketIdForEmail(email);
    }
    return 'Basket1';
  }

  // Profile
  Future<UserProfileModel> getUserInfo() async {
    final response = await _apiClient.get(ApiEndpoints.profileInfo);
    return UserProfileModel.fromJson(parseMap(response.data));
  }

  Future<ImpactStatsModel> getImpactStats() async {
    final response = await _apiClient.get(ApiEndpoints.profileImpactStats);
    return ImpactStatsModel.fromJson(parseMap(response.data));
  }

  // Addresses
  Future<List<AddressApiModel>> getAddresses() async {
    final response = await _apiClient.get(ApiEndpoints.addresses);
    return parseMapList(response.data).map(AddressApiModel.fromJson).toList();
  }

  Future<void> saveAddress({
    required String label,
    required double latitude,
    required double longitude,
    required String details,
  }) async {
    await _apiClient.post(
      ApiEndpoints.addresses,
      data: {
        'lable': label,
        'latitude': latitude,
        'longitude': longitude,
        'details': details,
      },
    );
  }

  Future<void> deleteAddress(int id) async {
    await _apiClient.delete('${ApiEndpoints.addresses}/$id');
  }

  // Catalog
  Future<List<MainSectionModel>> getMainSections() async {
    final response = await _apiClient.get(ApiEndpoints.mainSections);
    return parseMapList(response.data).map(MainSectionModel.fromJson).toList();
  }

  Future<List<BranchModel>> getNearBranches({
    required int mainSectionId,
    required double latitude,
    required double longitude,
    String? search,
    String? sort,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.nearBranches,
      queryParameters: {
        'MainSectionId': mainSectionId,
        'Latitude': latitude,
        'Longitude': longitude,
        if (search != null && search.isNotEmpty) 'Search': search,
        if (sort != null && sort.isNotEmpty) 'Sort': sort,
      },
    );
    return parseMapList(response.data).map(BranchModel.fromJson).toList();
  }

  Future<BranchModel> getBranch(int id) async {
    final response = await _apiClient.get(ApiEndpoints.branch(id));
    return BranchModel.fromJson(parseMap(response.data));
  }

  Future<List<CategoryModel>> getBranchCategories(int branchId) async {
    final response = await _apiClient.get(ApiEndpoints.branchCategories(branchId));
    return parseMapList(response.data).map(CategoryModel.fromJson).toList();
  }

  Future<List<ItemModel>> getBranchItems(
    int branchId, {
    int? categoryId,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.branchItems(branchId),
      queryParameters: {
        if (categoryId != null) 'CategoryId': categoryId,
      },
    );
    return parseMapList(response.data).map(ItemModel.fromJson).toList();
  }

  Future<ItemModel> getItem(int id) async {
    final response = await _apiClient.get(ApiEndpoints.item(id));
    return ItemModel.fromJson(parseMap(response.data));
  }

  // Favorites
  Future<List<FavoriteBranchModel>> getFavorites({String? search}) async {
    final response = await _apiClient.get(
      ApiEndpoints.favorites,
      queryParameters: {
        if (search != null && search.isNotEmpty) 'Search': search,
      },
    );
    return parseMapList(response.data).map(FavoriteBranchModel.fromJson).toList();
  }

  Future<void> addFavorite(int branchId) async {
    await _apiClient.post(
      ApiEndpoints.favorites,
      queryParameters: {'branchId': branchId},
    );
  }

  Future<void> removeFavorite(int favoriteId) async {
    await _apiClient.delete(
      ApiEndpoints.favorites,
      queryParameters: {'Id': favoriteId},
    );
  }

  // Reviews
  Future<List<ReviewStoryModel>> getReviewStories() async {
    final response = await _apiClient.get(ApiEndpoints.reviewStories);
    return parseMapList(response.data).map(ReviewStoryModel.fromJson).toList();
  }

  Future<List<BranchReviewModel>> getBranchReviews(int branchId) async {
    final response = await _apiClient.get(ApiEndpoints.branchReviews(branchId));
    return parseMapList(response.data).map(BranchReviewModel.fromJson).toList();
  }

  // Marketplace
  Future<PagedResult<MarketplaceProductModel>> getUserMarket({
    String? search,
    int pageIndex = 1,
    int pageSize = 20,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.userMarket,
      queryParameters: {
        if (search != null && search.isNotEmpty) 'Search': search,
        'PageIndex': pageIndex,
        'PageSize': pageSize,
      },
    );
    return PagedResult.fromJson(
      response.data,
      MarketplaceProductModel.fromJson,
    );
  }

  Future<MarketplaceProductModel> getUserMarketProduct(int id) async {
    final response = await _apiClient.get('${ApiEndpoints.userMarket}/$id');
    return MarketplaceProductModel.fromJson(parseMap(response.data));
  }

  Future<void> addUserMarketProduct({
    required String name,
    required String description,
    required String country,
    required String city,
    required String phone,
    required String whatsApp,
    required String price,
    List<MultipartFile>? photos,
  }) async {
    final formData = FormData.fromMap({
      'Name': name,
      'Discription': description,
      'Country': country,
      'City': city,
      'Phone': phone,
      'WhatsApp': whatsApp,
      'Price': price,
      if (photos != null) 'Photos': photos,
    });

    await _apiClient.postMultipart(ApiEndpoints.userMarket, data: formData);
  }

  // Basket
  Future<BasketModel> getBasket() async {
    final basketId = await _basketId();
    final response = await _apiClient.get(
      ApiEndpoints.basket,
      queryParameters: {'id': basketId},
    );
    return BasketModel.fromJson(parseMap(response.data));
  }

  Future<BasketModel> updateBasket(List<BasketItemModel> items) async {
    final basketId = await _basketId();
    final response = await _apiClient.post(
      ApiEndpoints.basket,
      queryParameters: {'id': basketId},
      data: {
        'items': items.map((item) => item.toJson()).toList(),
      },
    );
    return BasketModel.fromJson(parseMap(response.data));
  }

  Future<void> clearBasket() async {
    final basketId = await _basketId();
    await _apiClient.delete(
      ApiEndpoints.basket,
      queryParameters: {'id': basketId},
    );
  }

  Future<void> addItemToBasket(ItemModel item, {int quantity = 1}) async {
    final basket = await getBasket();
    final items = List<BasketItemModel>.from(basket.items);
    final index = items.indexWhere((entry) => entry.id == item.id);

    if (index >= 0) {
      final current = items[index];
      items[index] = BasketItemModel(
        id: current.id,
        productName: current.productName,
        price: current.price,
        quantity: current.quantity + quantity,
        branchId: current.branchId,
        pictureUrl: current.pictureUrl,
      );
    } else {
      items.add(
        BasketItemModel(
          id: item.id,
          productName: item.name,
          price: item.price,
          quantity: quantity,
          branchId: item.branchId,
          pictureUrl: item.imageUrl,
        ),
      );
    }

    await updateBasket(items);
  }

  // Orders
  Future<List<DeliveryMethodModel>> getDeliveryMethods() async {
    final response = await _apiClient.get(ApiEndpoints.deliveryMethods);
    return parseMapList(response.data)
        .map(DeliveryMethodModel.fromJson)
        .toList();
  }

  Future<List<OrderApiModel>> getOrders() async {
    final response = await _apiClient.get(ApiEndpoints.orders);
    return parseMapList(response.data).map(OrderApiModel.fromJson).toList();
  }

  Future<OrderApiModel> getOrder(int id) async {
    final response = await _apiClient.get(
      ApiEndpoints.orders,
      queryParameters: {'id': id},
    );
    return OrderApiModel.fromJson(parseMap(response.data));
  }

  Future<OrderApiModel> createOrder({
    required int deliveryMethodId,
    required String name,
    required String phoneNumber,
    required double latitude,
    required double longitude,
    required String distinctiveMark,
    required int paymentMethod,
  }) async {
    final basketId = await _basketId();
    final response = await _apiClient.post(
      ApiEndpoints.orders,
      data: {
        'basketId': basketId,
        'deliveryMethodId': deliveryMethodId,
        'shippingAddress': {
          'name': name,
          'phoneNumber': phoneNumber,
          'longitude': longitude,
          'latitude': latitude,
          'distinctiveMark': distinctiveMark,
        },
        'paymentMethod': paymentMethod,
      },
    );
    return OrderApiModel.fromJson(parseMap(response.data));
  }
}
