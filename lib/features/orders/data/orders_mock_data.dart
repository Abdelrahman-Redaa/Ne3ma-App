enum OrderStatus {
  preparing,
  onTheWay,
  delivered,
  cancelled,
}

extension OrderStatusX on OrderStatus {
  String get label {
    return switch (this) {
      OrderStatus.preparing => 'قيد التحضير',
      OrderStatus.onTheWay => 'في الطريق',
      OrderStatus.delivered => 'تم التوصيل',
      OrderStatus.cancelled => 'ملغي',
    };
  }

  String get filterId {
    return switch (this) {
      OrderStatus.preparing => 'preparing',
      OrderStatus.onTheWay => 'on_the_way',
      OrderStatus.delivered => 'delivered',
      OrderStatus.cancelled => 'cancelled',
    };
  }
}

class OrderItem {
  const OrderItem({
    required this.name,
    required this.quantity,
    required this.price,
  });

  final String name;
  final int quantity;
  final double price;

  String get totalLabel => '${(price * quantity).toStringAsFixed(0)} جنيه';
}

class OrderModel {
  const OrderModel({
    required this.id,
    required this.storeName,
    required this.status,
    required this.total,
    required this.date,
    required this.address,
    required this.items,
    required this.paymentMethod,
    this.imageAsset,
  });

  final String id;
  final String storeName;
  final OrderStatus status;
  final double total;
  final String date;
  final String address;
  final List<OrderItem> items;
  final String paymentMethod;
  final String? imageAsset;

  String get totalLabel => '${total.toStringAsFixed(0)} جنيه';
  String get orderNumber => '#$id';
}

const mockOrders = <OrderModel>[
  OrderModel(
    id: '1024',
    storeName: 'ماكدونالز',
    status: OrderStatus.preparing,
    total: 275,
    date: '16 يونيو 2026 - 02:30 م',
    address: 'القاهرة، مدينة نصر، شارع عباس العقاد',
    paymentMethod: 'الدفع عند الاستلام',
    imageAsset: 'assets/restaurants/mcdonalds.png',
    items: [
      OrderItem(name: 'برجر كلاسيك', quantity: 2, price: 125),
    ],
  ),
  OrderModel(
    id: '1023',
    storeName: 'هايبر وان',
    status: OrderStatus.onTheWay,
    total: 55,
    date: '15 يونيو 2026 - 08:15 م',
    address: 'القاهرة، مدينة نصر، شارع عباس العقاد',
    paymentMethod: 'الدفع عند الاستلام',
    imageAsset: 'assets/supermarket/hyper_one.png',
    items: [
      OrderItem(name: 'طماطم', quantity: 1, price: 15),
      OrderItem(name: 'فلفل ألوان', quantity: 1, price: 25),
    ],
  ),
  OrderModel(
    id: '1022',
    storeName: 'عناية',
    status: OrderStatus.delivered,
    total: 350,
    date: '14 يونيو 2026 - 11:00 ص',
    address: 'القاهرة، مدينة نصر، شارع عباس العقاد',
    paymentMethod: 'بطاقة ائتمان',
    imageAsset: 'assets/beauty/enaya.png',
    items: [
      OrderItem(name: 'سيروم فيتامين سي', quantity: 1, price: 350),
    ],
  ),
  OrderModel(
    id: '1021',
    storeName: 'كنتاكي',
    status: OrderStatus.cancelled,
    total: 200,
    date: '12 يونيو 2026 - 07:45 م',
    address: 'القاهرة، مدينة نصر، شارع عباس العقاد',
    paymentMethod: 'الدفع عند الاستلام',
    imageAsset: 'assets/restaurants/kfc.png',
    items: [
      OrderItem(name: 'برجر هاليبينو', quantity: 1, price: 200),
    ],
  ),
];

OrderModel findOrder(String id) {
  return mockOrders.firstWhere(
    (order) => order.id == id,
    orElse: () => mockOrders.first,
  );
}
