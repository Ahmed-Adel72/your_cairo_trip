import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/custom_button.dart';

class BudgetCardWidget extends StatelessWidget {
  final TextEditingController budgetController;
  final VoidCallback onDiscover;

  const BudgetCardWidget({
    super.key,
    required this.budgetController,
    required this.onDiscover,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Label ──
          Text(AppStrings.budgetLabel, style: AppTextStyles.budgetLabel),

          SizedBox(height: 12.h),

          // ── Input Field ──
          _BudgetInputField(controller: budgetController),

          SizedBox(height: 16.h),

          // ── Discover Button ──
          CustomButton(
            label: AppStrings.discoverBtn,
            icon: Icons.travel_explore_rounded,
            onPressed: onDiscover,
          ),
        ],
      ),
    );
  }
}

// ─── Private Widget ───────────────────────────────────────────────────────────

class _BudgetInputField extends StatelessWidget {
  final TextEditingController controller;
  const _BudgetInputField({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          // ── Calculator Icon ──
          Container(
            decoration: BoxDecoration(
              color: AppColors.fieldBg,
              borderRadius: BorderRadius.all(Radius.circular(10.r)),
            ),
            padding: EdgeInsets.all(12.r),
            child: Icon(
              Icons.calculate_outlined,
              color: AppColors.primary,
              size: 23.sp,
            ),
          ),

          // ── Amount Input ──
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: AppTextStyles.budgetAmount,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 8.w),
              ),
            ),
          ),

          // ── Currency Label ──
          Container(
            decoration: BoxDecoration(
              color: AppColors.fieldBg,
              borderRadius: BorderRadius.all(Radius.circular(10.r)),
            ),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
            child: Text(AppStrings.currency, style: AppTextStyles.currency),
          ),
        ],
      ),
    );
  }
}
