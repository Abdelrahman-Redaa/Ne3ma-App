class ProfileUser {
  const ProfileUser({
    required this.name,
    required this.phone,
    required this.email,
    this.avatarAsset,
    this.ordersCount = 0,
    this.favoritesCount = 0,
    this.addressesCount = 0,
  });

  final String name;
  final String phone;
  final String email;
  final String? avatarAsset;
  final int ordersCount;
  final int favoritesCount;
  final int addressesCount;
}

class ProfileMenuItem {
  const ProfileMenuItem({
    required this.id,
    required this.title,
    required this.icon,
    this.subtitle,
  });

  final String id;
  final String title;
  final String icon;
  final String? subtitle;
}

const mockProfileUser = ProfileUser(
  name: 'أحمد محمد',
  phone: '01012345678',
  email: 'ahmed@example.com',
  avatarAsset: 'assets/profile/avatar.png',
  ordersCount: 12,
  favoritesCount: 5,
  addressesCount: 3,
);

const profileMenuItems = <ProfileMenuItem>[
  ProfileMenuItem(
    id: 'addresses',
    title: 'العناوين المحفوظة',
    icon: 'location',
    subtitle: 'إدارة عناوين التوصيل',
  ),
  ProfileMenuItem(
    id: 'favorites',
    title: 'الأماكن المفضلة',
    icon: 'favorite',
    subtitle: 'المتاجر والمنتجات المفضلة',
  ),
  ProfileMenuItem(
    id: 'notifications',
    title: 'الإشعارات',
    icon: 'notifications',
    subtitle: 'تفعيل وتخصيص الإشعارات',
  ),
  ProfileMenuItem(
    id: 'payment',
    title: 'طرق الدفع',
    icon: 'payment',
    subtitle: 'البطاقات والمحافظ الإلكترونية',
  ),
  ProfileMenuItem(
    id: 'stats',
    title: 'الإحصائيات',
    icon: 'stats',
    subtitle: 'طلباتك ونشاطك',
  ),
  ProfileMenuItem(
    id: 'privacy',
    title: 'الخصوصية والأمان',
    icon: 'privacy',
    subtitle: 'كلمة المرور والبيانات',
  ),
  ProfileMenuItem(
    id: 'support',
    title: 'الدعم والمساعدة',
    icon: 'support',
    subtitle: 'تواصل معنا',
  ),
];
