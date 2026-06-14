import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static TextStyle get _base => GoogleFonts.cairo();

  static TextStyle get heading24 => _base.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  static TextStyle get heading20 => _base.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      );

  static TextStyle get body16 => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.textPrimary,
      );

  static TextStyle get body16Secondary => body16.copyWith(
        color: AppColors.textSecondary,
      );

  static TextStyle get body16Primary => body16.copyWith(
        color: AppColors.primary,
      );

  static TextStyle get body16Muted => body16.copyWith(
        color: AppColors.textMuted,
      );

  static TextStyle get button20 => _base.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      );

  static TextStyle get logo48 => GoogleFonts.notoNastaliqUrdu(
        fontSize: 48,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
      );

  static TextStyle get logo96 => GoogleFonts.notoNastaliqUrdu(
        fontSize: 96,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
      );
}
