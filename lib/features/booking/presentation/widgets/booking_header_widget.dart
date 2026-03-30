import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_cairo_trip/core/constants/app_strings.dart';
import '../../../../core/constants/app_colors.dart';

class BookingHeaderWidget extends StatelessWidget {
  final String placeName;
  final String placeImage;

  const BookingHeaderWidget({
    super.key,
    required this.placeName,
    required this.placeImage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Place Image ──
        ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: Image.asset(
            placeImage,
            height: 180.h,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 180.h,
              decoration: BoxDecoration(
                color: const Color(0xFFE8D5B0),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Center(
                child: Icon(
                  Icons.image_not_supported,
                  color: Colors.grey,
                  size: 50.sp,
                ),
              ),
            ),
          ),
        ),

        SizedBox(height: 16.h),

        // ── Place Name ──
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
            children: [
              const TextSpan(text: 'المكان : '),
              TextSpan(
                text: placeName,
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 6.h),

        // ── Subtitle ──
        Text(
          AppStrings.selectDate,
          style: TextStyle(color: AppColors.textLight, fontSize: 14.sp),
        ),
      ],
    );
  }
}
