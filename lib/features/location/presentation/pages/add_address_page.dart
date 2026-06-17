import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/data/neama_api_repository.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../home/presentation/widgets/home_search_bar.dart';
import '../widgets/location_map_picker.dart';

class AddAddressPage extends ConsumerStatefulWidget {
  const AddAddressPage({super.key});

  @override
  ConsumerState<AddAddressPage> createState() => _AddAddressPageState();
}

class _AddAddressPageState extends ConsumerState<AddAddressPage> {
  String _selectedType = 'home';
  LatLng? _selectedLocation;

  static const _addressTypes = [
    _AddressType(id: 'home', label: 'المنزل'),
    _AddressType(id: 'work', label: 'العمل'),
    _AddressType(id: 'other', label: 'آخري'),
  ];

  Future<void> _confirmLocation() async {
    if (_selectedLocation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('انتظر تحميل الخريطة أولاً')),
      );
      return;
    }

    final label = _addressTypes
        .firstWhere((type) => type.id == _selectedType)
        .label;

    try {
      await ref.read(neamaApiRepositoryProvider).saveAddress(
            label: label,
            latitude: _selectedLocation!.latitude,
            longitude: _selectedLocation!.longitude,
            details:
                'خط العرض: ${_selectedLocation!.latitude.toStringAsFixed(4)}, خط الطول: ${_selectedLocation!.longitude.toStringAsFixed(4)}',
          );
      ref.invalidate(addressesProvider);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم حفظ العنوان بنجاح')),
      );
      context.pop();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(apiErrorMessage(error))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 16, 0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                  ),
                  Expanded(
                    child: Text(
                      'إضافة عنوان جديد',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading24.copyWith(fontSize: 22),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: LocationMapPicker(
                    onLocationChanged: (position) {
                      setState(() => _selectedLocation = position);
                    },
                  ),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    height: 34,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      reverse: true,
                      itemCount: _addressTypes.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final type = _addressTypes[index];
                        final isSelected = _selectedType == type.id;

                        return GestureDetector(
                          onTap: () => setState(() => _selectedType = type.id),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.inputBackground,
                              borderRadius: BorderRadius.circular(17),
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.inputBorder,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              type.label,
                              style: AppTextStyles.body16.copyWith(
                                fontSize: 14,
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  const HomeSearchBar(),
                  const SizedBox(height: 12),
                  AppButton(
                    label: 'تأكيد الموقع',
                    onPressed: _confirmLocation,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _OutlineActionButton(
                          label: 'حفظ العنوان',
                          onTap: _confirmLocation,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _OutlineActionButton(
                          label: 'العناوين المحفوظة',
                          icon: Icons.bookmark_outline,
                          onTap: () => context.push(AppRoutes.savedAddresses),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddressType {
  const _AddressType({required this.id, required this.label});

  final String id;
  final String label;
}

class _OutlineActionButton extends StatelessWidget {
  const _OutlineActionButton({
    required this.label,
    required this.onTap,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.inputBackground,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 42,
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: AppColors.primary),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: AppTextStyles.body16.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
