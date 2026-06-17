class CustomerReview {
  const CustomerReview({
    required this.id,
    required this.customerName,
    required this.rating,
    required this.comment,
    required this.date,
    required this.storeName,
  });

  final String id;
  final String customerName;
  final double rating;
  final String comment;
  final String date;
  final String storeName;
}

class CustomerProfile {
  const CustomerProfile({
    required this.id,
    required this.name,
    required this.imageAsset,
    required this.reviews,
  });

  final String id;
  final String name;
  final String imageAsset;
  final List<CustomerReview> reviews;
}

const customerProfiles = <CustomerProfile>[
  CustomerProfile(
    id: '1',
    name: 'حسن',
    imageAsset: 'assets/home/stories/story_1.png',
    reviews: [
      CustomerReview(
        id: 'r1',
        customerName: 'حسن',
        rating: 5,
        comment: 'توصيل سريع جداً والأكل وصل ساخن. تجربة ممتازة!',
        date: '10 يونيو 2026',
        storeName: 'ماكدونالز',
      ),
      CustomerReview(
        id: 'r2',
        customerName: 'حسن',
        rating: 4.5,
        comment: 'المنتجات طازة والأسعار مناسبة.',
        date: '5 يونيو 2026',
        storeName: 'هايبر وان',
      ),
    ],
  ),
  CustomerProfile(
    id: '2',
    name: 'سارة',
    imageAsset: 'assets/home/stories/story_2.png',
    reviews: [
      CustomerReview(
        id: 'r3',
        customerName: 'سارة',
        rating: 5,
        comment: 'منتجات العناية أصلية والتغليف ممتاز.',
        date: '8 يونيو 2026',
        storeName: 'عناية',
      ),
    ],
  ),
  CustomerProfile(
    id: '3',
    name: 'أحمد',
    imageAsset: 'assets/home/stories/story_3.png',
    reviews: [
      CustomerReview(
        id: 'r4',
        customerName: 'أحمد',
        rating: 4,
        comment: 'الكنافة لذيذة جداً، هطلب تاني.',
        date: '3 يونيو 2026',
        storeName: 'حلواني العبد',
      ),
    ],
  ),
  CustomerProfile(
    id: '4',
    name: 'منى',
    imageAsset: 'assets/home/stories/story_4.png',
    reviews: [
      CustomerReview(
        id: 'r5',
        customerName: 'منى',
        rating: 4.8,
        comment: 'تطبيق سهل الاستخدام وخدمة العملاء محترمة.',
        date: '1 يونيو 2026',
        storeName: 'كنتاكي',
      ),
    ],
  ),
];

CustomerProfile findCustomerProfile(String id) {
  return customerProfiles.firstWhere(
    (profile) => profile.id == id,
    orElse: () => customerProfiles.first,
  );
}
