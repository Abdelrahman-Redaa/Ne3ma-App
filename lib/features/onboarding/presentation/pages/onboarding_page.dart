import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/onboarding_assets.dart';
import '../../../../core/routing/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../widgets/onboarding_background.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _currentPage = 0;

  static const _pages = [
    _OnboardingData(
      title: 'بضغطة زر وصل الخير لمكانه',
      imageAsset: OnboardingAssets.page1,
      background: OnboardingBackgroundVariant.page1,
      titleAtTop: false,
      imageAlignment: Alignment(0, -0.15),
    ),
    _OnboardingData(
      title: 'خصم 50% ليك و 100% حفاظ علي البيئة',
      imageAsset: OnboardingAssets.page2,
      background: OnboardingBackgroundVariant.page2,
      titleAtTop: true,
      imageAlignment: Alignment(0, 0.2),
    ),
    _OnboardingData(
      title: 'زيادة عندك فرصة عند غيرك',
      imageAsset: OnboardingAssets.page3,
      background: OnboardingBackgroundVariant.page3,
      titleAtTop: false,
      imageAlignment: Alignment(0, -0.1),
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _skip() => context.go(AppRoutes.login);

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      return;
    }
    context.go(AppRoutes.login);
  }

  void _back() {
    if (_currentPage > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = _currentPage == _pages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              return _OnboardingSlide(data: _pages[index]);
            },
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
              child: SizedBox(
                height: 48,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (_currentPage == 0)
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.translate, size: 24),
                        color: AppColors.textPrimary,
                      )
                    else
                      IconButton(
                        onPressed: _back,
                        icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                        color: AppColors.textPrimary,
                      ),
                    if (!isLastPage)
                      TextButton(
                        onPressed: _skip,
                        child: Text(
                          'تخطي',
                          style: AppTextStyles.body16,
                        ),
                      )
                    else
                      const SizedBox(width: 64),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 16,
            bottom: 40,
            child: SafeArea(
              child: GestureDetector(
                onTap: _next,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isLastPage ? Icons.check : Icons.arrow_forward,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingData {
  const _OnboardingData({
    required this.title,
    required this.imageAsset,
    required this.background,
    required this.titleAtTop,
    required this.imageAlignment,
  });

  final String title;
  final String imageAsset;
  final OnboardingBackgroundVariant background;
  final bool titleAtTop;
  final Alignment imageAlignment;
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({required this.data});

  final _OnboardingData data;

  @override
  Widget build(BuildContext context) {
    final title = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        data.title,
        textAlign: TextAlign.center,
        style: AppTextStyles.heading24.copyWith(
          fontSize: 30,
          height: 1.35,
          fontWeight: FontWeight.w700,
        ),
      ),
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        OnboardingBackground(variant: data.background),
        SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 48),
              if (data.titleAtTop) ...[
                const SizedBox(height: 8),
                title,
                const SizedBox(height: 8),
              ],
              Expanded(
                child: Align(
                  alignment: data.imageAlignment,
                  child: Image.asset(
                    data.imageAsset,
                    fit: BoxFit.contain,
                    width: MediaQuery.sizeOf(context).width,
                  ),
                ),
              ),
              if (!data.titleAtTop) ...[
                title,
                const SizedBox(height: 100),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
