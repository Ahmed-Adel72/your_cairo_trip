import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';

class BookingFooterWidget extends StatelessWidget {
  final int personCount;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onConfirm;

  const BookingFooterWidget({
    super.key,
    required this.personCount,
    required this.onIncrement,
    required this.onDecrement,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ── Person Counter Row ──
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ── Label ──
            Text(
              AppStrings.personCount,
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 20.sp,
                fontWeight: FontWeight.w600,
              ),
            ),

            // ── Counter ──
            Row(
              children: [
                // Decrement
                _CounterButton(icon: Icons.remove, onTap: onDecrement),

                SizedBox(width: 16.w),

                // Count
                Text(
                  '$personCount',
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(width: 16.w),

                // Increment
                _CounterButton(icon: Icons.add, onTap: onIncrement),
              ],
            ),
          ],
        ),

        SizedBox(height: 20.h),

        // ── Confirm Button ──
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: onConfirm,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              padding: EdgeInsets.symmetric(vertical: 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14.r),
              ),
              elevation: 3,
            ),
            child: Text(
              AppStrings.confirmBooking,
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Counter Button ──────────────────────────────────────────────────────────

class _CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CounterButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32.w,
        height: 32.h,
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.primary.withOpacity(0.5)),
        ),
        child: Icon(icon, color: AppColors.primary, size: 18.sp),
      ),
    );
  }
}
