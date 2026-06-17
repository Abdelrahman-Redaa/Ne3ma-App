import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/data/neama_api_repository.dart';
import '../../../../core/models/api_models.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/providers/api_providers.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';

class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({super.key, this.orderType = 'delivery'});

  final String orderType;

  @override
  ConsumerState<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends ConsumerState<CheckoutPage> {
  int? _selectedAddressId;
  int _paymentMethod = 0;
  int? _deliveryMethodId;
  bool _isSubmitting = false;

  bool get _isDelivery => widget.orderType != 'pickup';

  Future<void> _submit() async {
    if (_isDelivery && _selectedAddressId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اختر عنوان التوصيل')),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    try {
      final methods = await ref.read(deliveryMethodsProvider.future);
      final deliveryMethodId =
          _deliveryMethodId ?? (methods.isNotEmpty ? methods.first.id : 1);

      AddressApiModel? address;
      if (_isDelivery) {
        final addresses = await ref.read(addressesProvider.future);
        address = addresses.firstWhere(
          (item) => item.id == _selectedAddressId,
          orElse: () => addresses.first,
        );
      }

      await ref.read(neamaApiRepositoryProvider).createOrder(
            deliveryMethodId: deliveryMethodId,
            name: 'مستخدم نعمه',
            phoneNumber: '01000000000',
            latitude: address?.latitude ?? AppConstants.defaultLatitude,
            longitude: address?.longitude ?? AppConstants.defaultLongitude,
            distinctiveMark: address?.details ?? 'بدون علامة مميزة',
            paymentMethod: _paymentMethod,
          );

      ref.invalidate(ordersProvider);
      ref.invalidate(basketProvider);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تم تأكيد طلبك بنجاح')),
      );
      context.go(AppRoutes.orders);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(apiErrorMessage(error))),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final addressesAsync = ref.watch(addressesProvider);
    final basketAsync = ref.watch(basketProvider);
    final deliveryMethodsAsync = ref.watch(deliveryMethodsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const BackButton(),
        title: Text('إتمام الطلب', style: AppTextStyles.heading20),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _SectionCard(
                    title: 'نوع الطلب',
                    child: Text(
                      _isDelivery ? 'توصيل للمنزل' : 'استلام من الفرع',
                      textAlign: TextAlign.right,
                      style: AppTextStyles.body16.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (_isDelivery) ...[
                    const SizedBox(height: 12),
                    _SectionCard(
                      title: 'عنوان التوصيل',
                      child: addressesAsync.when(
                        loading: () => const CircularProgressIndicator(),
                        error: (error, _) => Text(apiErrorMessage(error)),
                        data: (addresses) {
                          if (addresses.isEmpty) {
                            return Text(
                              'لا توجد عناوين محفوظة',
                              style: AppTextStyles.body16Secondary,
                            );
                          }

                          _selectedAddressId ??= addresses.first.id;

                          return Column(
                            children: addresses.map((address) {
                              final isSelected =
                                  _selectedAddressId == address.id;
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: _SelectableTile(
                                  title: address.label,
                                  subtitle: address.details,
                                  isSelected: isSelected,
                                  onTap: () => setState(
                                    () => _selectedAddressId = address.id,
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        },
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  _SectionCard(
                    title: 'طريقة الدفع',
                    child: Column(
                      children: [
                        _SelectableTile(
                          title: 'الدفع عند الاستلام',
                          subtitle: 'ادفع نقداً عند استلام الطلب',
                          isSelected: _paymentMethod == 0,
                          onTap: () => setState(() => _paymentMethod = 0),
                        ),
                        const SizedBox(height: 8),
                        _SelectableTile(
                          title: 'بطاقة ائتمان',
                          subtitle: 'Visa / Mastercard',
                          isSelected: _paymentMethod == 1,
                          onTap: () => setState(() => _paymentMethod = 1),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  deliveryMethodsAsync.when(
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                    data: (methods) {
                      if (methods.isEmpty) return const SizedBox.shrink();
                      _deliveryMethodId ??= methods.first.id;
                      return _SectionCard(
                        title: 'طريقة التوصيل',
                        child: Column(
                          children: methods.map((method) {
                            final isSelected =
                                _deliveryMethodId == method.id;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: _SelectableTile(
                                title: method.shortName,
                                subtitle:
                                    '${method.description} - ${method.cost.toStringAsFixed(0)} جنيه',
                                isSelected: isSelected,
                                onTap: () => setState(
                                  () => _deliveryMethodId = method.id,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  basketAsync.when(
                    loading: () => const SizedBox.shrink(),
                    error: (_, __) => const SizedBox.shrink(),
                    data: (basket) => _SectionCard(
                      title: 'ملخص الطلب',
                      child: Column(
                        children: [
                          _SummaryRow(
                            label: 'المجموع الفرعي',
                            value: '${basket.subtotal.toStringAsFixed(0)} جنيه',
                          ),
                          const SizedBox(height: 8),
                          _SummaryRow(
                            label: 'رسوم التوصيل',
                            value:
                                '${basket.shippingPrice.toStringAsFixed(0)} جنيه',
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Divider(height: 1),
                          ),
                          _SummaryRow(
                            label: 'الإجمالي',
                            value:
                                '${(basket.total > 0 ? basket.total : basket.subtotal).toStringAsFixed(0)} جنيه',
                            isTotal: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: AppButton(
                label: 'تأكيد الطلب',
                isLoading: _isSubmitting,
                onPressed: _isSubmitting ? null : _submit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, textAlign: TextAlign.right, style: AppTextStyles.heading20),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _SelectableTile extends StatelessWidget {
  const _SelectableTile({
    required this.title,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected
          ? AppColors.primary.withValues(alpha: 0.06)
          : AppColors.inputBackground,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                color: isSelected ? AppColors.primary : AppColors.textMuted,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(title, textAlign: TextAlign.right),
                    Text(
                      subtitle,
                      textAlign: TextAlign.right,
                      style: AppTextStyles.body16Secondary.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.isTotal = false,
  });

  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final labelStyle = isTotal
        ? AppTextStyles.body16.copyWith(fontWeight: FontWeight.w700)
        : AppTextStyles.body16Secondary;
    final valueStyle = isTotal
        ? AppTextStyles.body16Primary.copyWith(fontWeight: FontWeight.w700)
        : AppTextStyles.body16;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(value, style: valueStyle),
        Text(label, style: labelStyle),
      ],
    );
  }
}
