class CartItem {
  const CartItem({
    required this.id,
    required this.name,
    required this.storeName,
    required this.price,
    required this.imageAsset,
    this.quantity = 1,
  });

  final String id;
  final String name;
  final String storeName;
  final double price;
  final String imageAsset;
  final int quantity;

  double get total => price * quantity;

  String get priceLabel => '${price.toStringAsFixed(0)} جنيه';

  String get totalLabel => '${total.toStringAsFixed(0)} جنيه';

  CartItem copyWith({int? quantity}) {
    return CartItem(
      id: id,
      name: name,
      storeName: storeName,
      price: price,
      imageAsset: imageAsset,
      quantity: quantity ?? this.quantity,
    );
  }
}

const initialCartItems = <CartItem>[
  CartItem(
    id: 'c1',
    name: 'برجر كلاسيك',
    storeName: 'ماكدونالز',
    price: 125,
    imageAsset: 'assets/restaurants/mcdonalds.png',
    quantity: 2,
  ),
  CartItem(
    id: 'c2',
    name: 'طماطم',
    storeName: 'هايبر وان',
    price: 15,
    imageAsset: 'assets/supermarket/products/tomato.png',
    quantity: 1,
  ),
  CartItem(
    id: 'c3',
    name: 'سيروم فيتامين سي',
    storeName: 'عناية',
    price: 350,
    imageAsset: 'assets/beauty/products/vitamin_c.png',
    quantity: 1,
  ),
];

const deliveryFee = 25.0;
