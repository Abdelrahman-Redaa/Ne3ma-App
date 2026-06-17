import '../utils/json_parser.dart';

class MainSectionModel {
  const MainSectionModel({
    required this.id,
    required this.name,
    this.iconUrl,
  });

  final int id;
  final String name;
  final String? iconUrl;

  factory MainSectionModel.fromJson(Map<String, dynamic> json) {
    return MainSectionModel(
      id: pickInt(json, ['id', 'Id']) ?? 0,
      name: pickString(json, ['name', 'Name']) ?? '',
      iconUrl: pickString(json, ['iconURL', 'iconUrl', 'IconURL']),
    );
  }
}

class BranchModel {
  const BranchModel({
    required this.id,
    required this.name,
    this.distanceKm,
    this.rate,
    this.logoUrl,
    this.coverUrl,
    this.openingTime,
    this.closingTime,
    this.latitude,
    this.longitude,
    this.partnerName,
  });

  final int id;
  final String name;
  final double? distanceKm;
  final double? rate;
  final String? logoUrl;
  final String? coverUrl;
  final String? openingTime;
  final String? closingTime;
  final double? latitude;
  final double? longitude;
  final String? partnerName;

  String get hoursLabel {
    if (openingTime == null && closingTime == null) return '--';
    return '${closingTime ?? '--'} - ${openingTime ?? '--'}';
  }

  String get distanceLabel {
    if (distanceKm == null) return '-- كم';
    return '${distanceKm!.toStringAsFixed(1)} كم';
  }

  factory BranchModel.fromJson(Map<String, dynamic> json) {
    return BranchModel(
      id: pickInt(json, ['id', 'Id', 'branchId', 'BranchId']) ?? 0,
      name: pickString(json, ['name', 'Name', 'branchName', 'BranchName']) ??
          '',
      distanceKm: pickDouble(json, ['distance', 'Distance', 'distanceKm']),
      rate: pickDouble(json, ['rate', 'Rate', 'rating', 'Rating']),
      logoUrl: pickString(json, ['logoUrl', 'LogoUrl', 'logo', 'Logo']),
      coverUrl: pickString(json, ['coverUrl', 'CoverUrl', 'cover', 'Cover']),
      openingTime: pickString(json, ['openingTime', 'OpeningTime']),
      closingTime: pickString(json, ['closingTime', 'ClosingTime']),
      latitude: pickDouble(json, ['latitude', 'Latitude']),
      longitude: pickDouble(json, ['longitude', 'Longitude']),
      partnerName: pickString(json, ['partnerName', 'PartnerName']),
    );
  }
}

class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.name,
  });

  final int id;
  final String name;

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: pickInt(json, ['id', 'Id']) ?? 0,
      name: pickString(json, ['name', 'Name']) ?? '',
    );
  }
}

class ItemModel {
  const ItemModel({
    required this.id,
    required this.name,
    required this.branchId,
    this.description,
    this.originalPrice = 0,
    this.discountPrice = 0,
    this.imageUrl,
    this.categoryId,
    this.categoryName,
    this.stockQuantity,
  });

  final int id;
  final String name;
  final int branchId;
  final String? description;
  final double originalPrice;
  final double discountPrice;
  final String? imageUrl;
  final int? categoryId;
  final String? categoryName;
  final int? stockQuantity;

  double get price => discountPrice > 0 ? discountPrice : originalPrice;

  String get priceLabel => '${price.toStringAsFixed(0)} جنيه';

  String get oldPriceLabel {
    if (originalPrice <= price) return '';
    return '${originalPrice.toStringAsFixed(0)} جنيه';
  }

  factory ItemModel.fromJson(Map<String, dynamic> json) {
    final original = pickDouble(json, ['originalPrice', 'OriginalPrice']) ?? 0;
    final discount = pickDouble(json, ['discountPrice', 'DiscountPrice']) ?? 0;

    return ItemModel(
      id: pickInt(json, ['id', 'Id']) ?? 0,
      name: pickString(json, ['name', 'Name']) ?? '',
      branchId: pickInt(json, ['branchId', 'BranchId']) ?? 0,
      description: pickString(json, ['description', 'Description']),
      originalPrice: original,
      discountPrice: discount,
      imageUrl: pickString(json, [
        'imageUrl',
        'ImageUrl',
        'pictureUrl',
        'PictureUrl',
        'image',
        'Image',
      ]),
      categoryId: pickInt(json, ['categoryId', 'CategoryId']),
      categoryName: pickString(json, ['categoryName', 'CategoryName']),
      stockQuantity: pickInt(json, ['stockQuantity', 'StockQuantity']),
    );
  }
}
