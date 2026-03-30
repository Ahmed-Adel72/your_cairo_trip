import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';

class TopBarWidget extends StatelessWidget {
  const TopBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
      color: AppColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // ── Title ──
          Row(
            children: [
              Icon(Icons.mosque_rounded, color: AppColors.primary, size: 26.sp),
              SizedBox(width: 8.w),
              Text(AppStrings.appTitle, style: AppTextStyles.appTitle),
            ],
          ),

          // ── Settings Button (commented) ──
          // ElevatedButton.icon(
          //   onPressed: () {},
          //   style: ElevatedButton.styleFrom(
          //     backgroundColor: AppColors.primary,
          //     foregroundColor: AppColors.white,
          //     shape: RoundedRectangleBorder(
          //       borderRadius: BorderRadius.circular(20.r),
          //     ),
          //     padding: EdgeInsets.symmetric(
          //       horizontal: 14.w,
          //       vertical: 8.h,
          //     ),
          //   ),
          //   icon: Icon(Icons.settings, size: 16.sp),
          //   label: Text(AppStrings.settings, style: AppTextStyles.settingsBtn),
          // ),
        ],
      ),
    );
  }
}
