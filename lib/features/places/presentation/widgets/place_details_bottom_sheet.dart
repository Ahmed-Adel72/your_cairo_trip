import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/model/place_item_model.dart';

class PlaceDetailsBottomSheet extends StatelessWidget {
  final PlaceItemModel place;

  const PlaceDetailsBottomSheet({super.key, required this.place});

  // ── Show Bottom Sheet ──
  static void show(BuildContext context, PlaceItemModel place) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PlaceDetailsBottomSheet(place: place),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.77),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: Column(
            children: [
              // ── Image Section ──
              _ImageSection(place: place),

              // ── Details Section ──
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        place.title,
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),

                      SizedBox(height: 12.h),

                      // ── Price ──
                      _DetailRow(
                        label: 'سعر التذكرة',
                        value: place.price,
                        valueColor: place.isFree
                            ? AppColors.freeBadgeText
                            : Colors.red,
                      ),

                      SizedBox(height: 12.h),

                      const Divider(color: Color(0xFFEEEEEE)),

                      SizedBox(height: 12.h),

                      // ── Working Hours ──
                      Row(
                        children: [
                          Icon(
                            Icons.access_time_rounded,
                            color: AppColors.primary,
                            size: 18.sp,
                          ),
                          SizedBox(width: 8.w),
                          Text(
                            'ساعات العمل',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textMedium,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 6.h),

                      Padding(
                        padding: EdgeInsets.only(right: 26.w),
                        child: Text(
                          place.workingHours,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppColors.textLight,
                          ),
                        ),
                      ),

                      SizedBox(height: 16.h),

                      const Divider(color: Color(0xFFEEEEEE)),

                      SizedBox(height: 12.h),

                      // ── Activities ──
                      Text(
                        'الأنشطة المتاحة',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),

                      SizedBox(height: 10.h),

                      // Activities List
                      ...place.activities.asMap().entries.map(
                        (entry) => _ActivityItem(
                          index: entry.key + 1,
                          activity: entry.value,
                        ),
                      ),

                      // SizedBox(height: 20.h),

                      // // ── Book Button ──
                      // SizedBox(
                      //   width: double.infinity,
                      //   child: ElevatedButton.icon(
                      //     onPressed: () {
                      //       Navigator.pop(context);
                      //       Navigator.push(
                      //         context,
                      //         MaterialPageRoute(
                      //           builder: (_) => BookingScreen(
                      //             placeName: place.title,
                      //             placeImage: place.imageUrl,
                      //           ),
                      //         ),
                      //       );
                      //     },
                      //     style: ElevatedButton.styleFrom(
                      //       backgroundColor: AppColors.primary,
                      //       foregroundColor: AppColors.white,
                      //       padding: EdgeInsets.symmetric(vertical: 14.h),
                      //       shape: RoundedRectangleBorder(
                      //         borderRadius: BorderRadius.circular(14.r),
                      //       ),
                      //       elevation: 3,
                      //     ),
                      //     icon: Icon(Icons.calendar_month_rounded, size: 20.sp),
                      //     label: Text(
                      //       AppStrings.bookTrip,
                      //       style: TextStyle(
                      //         fontSize: 16.sp,
                      //         fontWeight: FontWeight.bold,
                      //       ),
                      //     ),
                      //   ),
                      // ),

                      // SizedBox(height: 16.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Image Section ────────────────────────────────────────────────────────────

class _ImageSection extends StatelessWidget {
  final PlaceItemModel place;

  const _ImageSection({required this.place});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // ── Image ──
        ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          child: Image.asset(
            place.imageUrl,
            height: 200.h,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 200.h,
              color: const Color(0xFFE8D5B0),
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

        // ── Close Button ──
        Positioned(
          top: 12.h,
          left: 12.w,
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 32.w,
              height: 32.h,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.close_rounded,
                color: AppColors.white,
                size: 18.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Detail Row ───────────────────────────────────────────────────────────────

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _DetailRow({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textMedium,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          value,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}

// ─── Activity Item ────────────────────────────────────────────────────────────

class _ActivityItem extends StatelessWidget {
  final int index;
  final String activity;

  const _ActivityItem({required this.index, required this.activity});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Number ──
          Container(
            width: 24.w,
            height: 24.h,
            decoration: const BoxDecoration(
              color: AppColors.primaryLight,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$index',
                style: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),

          SizedBox(width: 10.w),

          // ── Activity Text ──
          Expanded(
            child: Text(
              activity,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.textMedium,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
