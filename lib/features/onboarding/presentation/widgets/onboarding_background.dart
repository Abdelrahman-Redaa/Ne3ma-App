import 'package:flutter/material.dart';

/// Decorative ellipse backgrounds matching Figma onboarding layouts.
class OnboardingBackground extends StatelessWidget {
  const OnboardingBackground({
    super.key,
    required this.variant,
  });

  final OnboardingBackgroundVariant variant;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        return Stack(
          clipBehavior: Clip.none,
          children: switch (variant) {
            OnboardingBackgroundVariant.page1 => [
              _blob(
                left: -width * 0.51,
                top: -height * 0.05,
                width: width * 1.93,
                height: height * 1.16,
                color: const Color(0xFFB8E8D8),
              ),
              _blob(
                left: 0,
                top: height * 0.105,
                width: width,
                height: height * 0.5,
                color: const Color(0xFFD4F0E6),
              ),
            ],
            OnboardingBackgroundVariant.page2 => [
              _blob(
                right: -width * 0.65,
                top: height * 0.22,
                width: width * 3.0,
                height: height * 1.24,
                color: const Color(0xFFB8E8D8),
              ),
              _blob(
                left: -width * 0.01,
                top: height * 0.32,
                width: width * 1.01,
                height: height * 0.55,
                color: const Color(0xFFD4F0E6),
              ),
            ],
            OnboardingBackgroundVariant.page3 => [
              _blob(
                right: -width * 0.85,
                top: -height * 0.18,
                width: width * 3.16,
                height: height * 1.43,
                color: const Color(0xFFB8E8D8),
              ),
              _blob(
                left: -width * 0.06,
                top: height * 0.1,
                width: width * 1.12,
                height: height * 0.51,
                color: const Color(0xFFD4F0E6),
              ),
            ],
          },
        );
      },
    );
  }

  Widget _blob({
    double? left,
    double? right,
    double? top,
    required double width,
    required double height,
    required Color color,
  }) {
    return Positioned(
      left: left,
      right: right,
      top: top,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(width),
        ),
      ),
    );
  }
}

enum OnboardingBackgroundVariant { page1, page2, page3 }
