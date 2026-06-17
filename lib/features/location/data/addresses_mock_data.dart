class SavedAddress {
  const SavedAddress({
    required this.id,
    required this.label,
    required this.type,
    required this.details,
    this.isDefault = false,
  });

  final String id;
  final String label;
  final String type;
  final String details;
  final bool isDefault;
}

const mockSavedAddresses = <SavedAddress>[
  SavedAddress(
    id: '1',
    label: 'المنزل',
    type: 'home',
    details: 'القاهرة، مدينة نصر، شارع عباس العقاد، عمارة 12',
    isDefault: true,
  ),
  SavedAddress(
    id: '2',
    label: 'العمل',
    type: 'work',
    details: 'القاهرة، مدينة نصر، مول سيتي ستارز، الدور الثالث',
  ),
  SavedAddress(
    id: '3',
    label: 'آخر',
    type: 'other',
    details: 'القاهرة، التجمع الخامس، شارع التسعين الشمالي',
  ),
];

SavedAddress get defaultAddress =>
    mockSavedAddresses.firstWhere((address) => address.isDefault);
