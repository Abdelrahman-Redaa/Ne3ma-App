class StoreItem {
  const StoreItem({
    required this.id,
    required this.name,
    required this.distance,
    required this.hours,
    required this.imageAsset,
    required this.coverAsset,
    this.rating = 4.5,
  });

  final String id;
  final String name;
  final String distance;
  final String hours;
  final String imageAsset;
  final String coverAsset;
  final double rating;
}

class StoreProductItem {
  const StoreProductItem({
    required this.id,
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.imageAsset,
    required this.rating,
    this.description,
    this.category,
    this.unitLabel,
  });

  final String id;
  final String name;
  final String price;
  final String oldPrice;
  final String imageAsset;
  final double rating;
  final String? description;
  final String? category;
  final String? unitLabel;

  CatalogProduct toCatalogProduct({String? location}) {
    return CatalogProduct(
      id: id,
      name: name,
      price: price,
      oldPrice: oldPrice,
      imageAsset: imageAsset,
      rating: rating,
      location: location,
      unitLabel: unitLabel,
    );
  }
}

class CatalogProduct {
  const CatalogProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.imageAsset,
    required this.rating,
    this.location,
    this.unitLabel,
  });

  final String id;
  final String name;
  final String price;
  final String oldPrice;
  final String imageAsset;
  final double rating;
  final String? location;
  final String? unitLabel;
}
