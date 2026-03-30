import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/constants/app_strings.dart';

class ImageSectionWidget extends StatelessWidget {
  final String imageUrl;
  final int index;

  const ImageSectionWidget({
    super.key,
    required this.imageUrl,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ── Place Image ──
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          child: Image.asset(
            imageUrl,
            height: 200.h,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 200.h,
              width: double.infinity,
              color: const Color(0xFFE8D5B0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.image_not_supported,
                      color: Colors.grey,
                      size: 50.sp,
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      AppStrings.imageNotFound,
                      style: TextStyle(color: Colors.grey, fontSize: 13.sp),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // ── Index Number Badge ──
        Positioned(
          bottom: 10.h,
          right: 12.w,
          child: Container(
            width: 32.w,
            height: 32.h,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text('$index', style: AppTextStyles.indexBadge),
            ),
          ),
        ),
      ],
    );
  }
}
