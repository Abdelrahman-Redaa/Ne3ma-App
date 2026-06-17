import '../utils/json_parser.dart';

class UserProfileModel {
  const UserProfileModel({
    required this.name,
    required this.email,
    this.phone,
    this.avatarUrl,
  });

  final String name;
  final String email;
  final String? phone;
  final String? avatarUrl;

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      name: pickString(json, ['name', 'Name']) ?? '',
      email: pickString(json, ['email', 'Email']) ?? '',
      phone: pickString(json, ['phone', 'Phone', 'phoneNumber', 'PhoneNumber']),
      avatarUrl: pickString(json, ['avatarUrl', 'AvatarUrl', 'imageUrl']),
    );
  }
}

class ImpactStatsModel {
  const ImpactStatsModel({
    this.ordersCount = 0,
    this.favoritesCount = 0,
    this.addressesCount = 0,
    this.savedFoodKg = 0,
    this.co2SavedKg = 0,
  });

  final int ordersCount;
  final int favoritesCount;
  final int addressesCount;
  final double savedFoodKg;
  final double co2SavedKg;

  factory ImpactStatsModel.fromJson(Map<String, dynamic> json) {
    return ImpactStatsModel(
      ordersCount: pickInt(json, ['ordersCount', 'OrdersCount', 'totalOrders']) ??
          0,
      favoritesCount:
          pickInt(json, ['favoritesCount', 'FavoritesCount', 'totalFavorites']) ??
              0,
      addressesCount:
          pickInt(json, ['addressesCount', 'AddressesCount', 'totalAddresses']) ??
              0,
      savedFoodKg:
          pickDouble(json, ['savedFoodKg', 'SavedFoodKg', 'foodSaved']) ?? 0,
      co2SavedKg: pickDouble(json, ['co2SavedKg', 'Co2SavedKg', 'co2Saved']) ??
          0,
    );
  }
}

class AddressApiModel {
  const AddressApiModel({
    required this.id,
    required this.label,
    required this.details,
    this.latitude,
    this.longitude,
    this.isDefault = false,
  });

  final int id;
  final String label;
  final String details;
  final double? latitude;
  final double? longitude;
  final bool isDefault;

  factory AddressApiModel.fromJson(Map<String, dynamic> json) {
    return AddressApiModel(
      id: pickInt(json, ['id', 'Id']) ?? 0,
      label: pickString(json, ['lable', 'label', 'Lable', 'Label']) ?? 'عنوان',
      details: pickString(json, ['details', 'Details']) ?? '',
      latitude: pickDouble(json, ['latitude', 'Latitude']),
      longitude: pickDouble(json, ['longitude', 'Longitude']),
      isDefault: jsonBool(pick(json, ['isDefault', 'IsDefault'])),
    );
  }
}

class FavoriteBranchModel {
  const FavoriteBranchModel({
    required this.id,
    required this.branchId,
    required this.name,
    this.distanceKm,
    this.rate,
    this.logoUrl,
    this.mainSectionName,
  });

  final int id;
  final int branchId;
  final String name;
  final double? distanceKm;
  final double? rate;
  final String? logoUrl;
  final String? mainSectionName;

  String get distanceLabel {
    if (distanceKm == null) return '-- كم';
    return '${distanceKm!.toStringAsFixed(1)} كم';
  }

  factory FavoriteBranchModel.fromJson(Map<String, dynamic> json) {
    return FavoriteBranchModel(
      id: pickInt(json, ['id', 'Id', 'favoriteId', 'FavoriteId']) ?? 0,
      branchId: pickInt(json, ['branchId', 'BranchId']) ?? 0,
      name: pickString(json, ['name', 'Name', 'branchName', 'BranchName']) ??
          '',
      distanceKm: pickDouble(json, ['distance', 'Distance', 'distanceKm']),
      rate: pickDouble(json, ['rate', 'Rate', 'rating', 'Rating']),
      logoUrl: pickString(json, ['logoUrl', 'LogoUrl', 'logo', 'Logo']),
      mainSectionName:
          pickString(json, ['mainSectionName', 'MainSectionName', 'sectionName']),
    );
  }
}

class ReviewStoryModel {
  const ReviewStoryModel({
    required this.id,
    required this.customerName,
    this.imageUrl,
    this.branchId,
    this.branchName,
    this.rating,
    this.comment,
  });

  final String id;
  final String customerName;
  final String? imageUrl;
  final int? branchId;
  final String? branchName;
  final double? rating;
  final String? comment;

  factory ReviewStoryModel.fromJson(Map<String, dynamic> json) {
    return ReviewStoryModel(
      id: (pickInt(json, ['id', 'Id', 'reviewId', 'ReviewId']) ?? 0).toString(),
      customerName: pickString(json, [
            'customerName',
            'CustomerName',
            'userName',
            'UserName',
            'name',
            'Name',
          ]) ??
          'عميل',
      imageUrl: pickString(json, ['imageUrl', 'ImageUrl', 'image', 'Image']),
      branchId: pickInt(json, ['branchId', 'BranchId']),
      branchName: pickString(json, ['branchName', 'BranchName']),
      rating: pickDouble(json, ['rating', 'Rating']),
      comment: pickString(json, ['comment', 'Comment']),
    );
  }
}

class BranchReviewModel {
  const BranchReviewModel({
    required this.id,
    required this.customerName,
    required this.comment,
    required this.rating,
    this.date,
    this.imageUrl,
  });

  final String id;
  final String customerName;
  final String comment;
  final double rating;
  final String? date;
  final String? imageUrl;

  factory BranchReviewModel.fromJson(Map<String, dynamic> json) {
    return BranchReviewModel(
      id: (pickInt(json, ['id', 'Id']) ?? 0).toString(),
      customerName: pickString(json, [
            'customerName',
            'CustomerName',
            'userName',
            'UserName',
            'name',
            'Name',
          ]) ??
          'عميل',
      comment: pickString(json, ['comment', 'Comment']) ?? '',
      rating: pickDouble(json, ['rating', 'Rating']) ?? 0,
      date: pickString(json, ['date', 'Date', 'createdAt', 'CreatedAt']),
      imageUrl: pickString(json, ['imageUrl', 'ImageUrl', 'image', 'Image']),
    );
  }
}

class MarketplaceProductModel {
  const MarketplaceProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.description,
    this.country,
    this.city,
    this.phone,
    this.whatsApp,
    this.imageUrls = const [],
  });

  final int id;
  final String name;
  final double price;
  final String? description;
  final String? country;
  final String? city;
  final String? phone;
  final String? whatsApp;
  final List<String> imageUrls;

  String get priceLabel => '${price.toStringAsFixed(0)} جنيه';

  String get locationLabel {
    final parts = [city, country].where((part) => part != null && part.isNotEmpty);
    return parts.join(' : ');
  }

  String? get primaryImage =>
      imageUrls.isNotEmpty ? imageUrls.first : null;

  factory MarketplaceProductModel.fromJson(Map<String, dynamic> json) {
    final photos = <String>[];
    final rawPhotos = json['photos'] ?? json['Photos'] ?? json['images'];
    if (rawPhotos is List) {
      for (final photo in rawPhotos) {
        if (photo is String) {
          photos.add(photo);
        } else if (photo is Map) {
          final url = pickString(Map<String, dynamic>.from(photo),
              ['url', 'Url', 'imageUrl', 'ImageUrl']);
          if (url != null) photos.add(url);
        }
      }
    }

    final singleImage = pickString(json, [
      'imageUrl',
      'ImageUrl',
      'pictureUrl',
      'PictureUrl',
      'photo',
      'Photo',
    ]);
    if (singleImage != null) photos.add(singleImage);

    return MarketplaceProductModel(
      id: pickInt(json, ['id', 'Id']) ?? 0,
      name: pickString(json, ['name', 'Name']) ?? '',
      price: pickDouble(json, ['price', 'Price']) ?? 0,
      description:
          pickString(json, ['discription', 'description', 'Discription', 'Description']),
      country: pickString(json, ['country', 'Country']),
      city: pickString(json, ['city', 'City']),
      phone: pickString(json, ['phone', 'Phone']),
      whatsApp: pickString(json, ['whatsApp', 'WhatsApp', 'whatsapp']),
      imageUrls: photos,
    );
  }
}

class BasketItemModel {
  const BasketItemModel({
    required this.id,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.branchId,
    this.pictureUrl,
  });

  final int id;
  final String productName;
  final double price;
  final int quantity;
  final int branchId;
  final String? pictureUrl;

  double get total => price * quantity;

  factory BasketItemModel.fromJson(Map<String, dynamic> json) {
    return BasketItemModel(
      id: pickInt(json, ['id', 'Id']) ?? 0,
      productName:
          pickString(json, ['productName', 'ProductName', 'name', 'Name']) ?? '',
      price: pickDouble(json, ['price', 'Price']) ?? 0,
      quantity: pickInt(json, ['quantity', 'Quantity']) ?? 1,
      branchId: pickInt(json, ['branchId', 'BranchId']) ?? 0,
      pictureUrl: pickString(json, ['pictureUrl', 'PictureUrl', 'imageUrl']),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'productName': productName,
        'pictureUrl': pictureUrl,
        'price': price,
        'branchId': branchId,
        'quantity': quantity,
      };
}

class BasketModel {
  const BasketModel({
    required this.id,
    required this.items,
    this.shippingPrice = 0,
    this.total = 0,
  });

  final String id;
  final List<BasketItemModel> items;
  final double shippingPrice;
  final double total;

  double get subtotal =>
      items.fold(0, (sum, item) => sum + item.total);

  factory BasketModel.fromJson(Map<String, dynamic> json) {
    final items = parseMapList(json['items'] ?? json['Items'])
        .map(BasketItemModel.fromJson)
        .toList();

    return BasketModel(
      id: pickString(json, ['id', 'Id', 'basketId', 'BasketId']) ?? '',
      items: items,
      shippingPrice:
          pickDouble(json, ['shippingPrice', 'ShippingPrice']) ?? 0,
      total: pickDouble(json, ['total', 'Total']) ?? 0,
    );
  }
}

class DeliveryMethodModel {
  const DeliveryMethodModel({
    required this.id,
    required this.shortName,
    required this.description,
    required this.cost,
    this.deliveryTime,
  });

  final int id;
  final String shortName;
  final String description;
  final double cost;
  final String? deliveryTime;

  factory DeliveryMethodModel.fromJson(Map<String, dynamic> json) {
    return DeliveryMethodModel(
      id: pickInt(json, ['id', 'Id']) ?? 0,
      shortName: pickString(json, ['shortName', 'ShortName']) ?? '',
      description: pickString(json, ['description', 'Description']) ?? '',
      cost: pickDouble(json, ['cost', 'Cost']) ?? 0,
      deliveryTime: pickString(json, ['deliveryTime', 'DeliveryTime']),
    );
  }
}

class OrderApiModel {
  const OrderApiModel({
    required this.id,
    required this.status,
    required this.total,
    this.date,
    this.storeName,
    this.address,
    this.paymentMethod,
    this.imageUrl,
    this.items = const [],
  });

  final int id;
  final int status;
  final double total;
  final String? date;
  final String? storeName;
  final String? address;
  final String? paymentMethod;
  final String? imageUrl;
  final List<BasketItemModel> items;

  String get orderNumber => '#$id';

  String get totalLabel => '${total.toStringAsFixed(0)} جنيه';

  String get statusLabel => orderStatusLabel(status);

  factory OrderApiModel.fromJson(Map<String, dynamic> json) {
    final items = parseMapList(json['items'] ?? json['orderItems'] ?? json['Items'])
        .map(BasketItemModel.fromJson)
        .toList();

    return OrderApiModel(
      id: pickInt(json, ['id', 'Id', 'orderId', 'OrderId']) ?? 0,
      status: pickInt(json, ['status', 'Status']) ?? 0,
      total: pickDouble(json, ['total', 'Total', 'orderTotal']) ?? 0,
      date: pickString(json, ['date', 'Date', 'createdAt', 'CreatedAt']),
      storeName: pickString(json, [
        'storeName',
        'StoreName',
        'branchName',
        'BranchName',
        'partnerName',
      ]),
      address: pickString(json, ['address', 'Address', 'shippingAddress']),
      paymentMethod:
          pickString(json, ['paymentMethod', 'PaymentMethod', 'payment']),
      imageUrl: pickString(json, ['imageUrl', 'ImageUrl', 'logoUrl']),
      items: items,
    );
  }
}

String orderStatusLabel(int status) {
  return switch (status) {
    0 => 'قيد الانتظار',
    3 => 'قيد التحضير',
    4 => 'في الطريق',
    5 => 'تم التوصيل',
    _ => 'غير معروف',
  };
}

class PagedResult<T> {
  const PagedResult({
    required this.items,
    this.pageIndex = 1,
    this.pageSize = 0,
    this.totalCount = 0,
  });

  final List<T> items;
  final int pageIndex;
  final int pageSize;
  final int totalCount;

  factory PagedResult.fromJson(
    dynamic data,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (data is List) {
      return PagedResult(
        items: parseMapList(data).map(fromJson).toList(),
      );
    }

    final map = parseMap(data);
    final items = parseMapList(
      map['items'] ?? map['data'] ?? map['results'] ?? map['value'],
    ).map(fromJson).toList();

    return PagedResult(
      items: items,
      pageIndex: pickInt(map, ['pageIndex', 'PageIndex']) ?? 1,
      pageSize: pickInt(map, ['pageSize', 'PageSize']) ?? items.length,
      totalCount: pickInt(map, ['totalCount', 'TotalCount']) ?? items.length,
    );
  }
}
