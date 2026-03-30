import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_cairo_trip/features/places/data/model/place_item_model.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/place_card_widget.dart';

class PlacesListScreen extends StatelessWidget {
  const PlacesListScreen({super.key});

  static const List<PlaceItemModel> _places = PlacesListData.cairoPlaces;

  static const double _budget = 500;
  static const double _estimatedCost = 275;
  static const double _remaining = _budget - _estimatedCost;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,

        // ── AppBar ──
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 0,
          centerTitle: true,
          title: Text(
            'الأماكن السياحية',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              color: AppColors.white,
              size: 20.sp,
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20.r)),
          ),
        ),

        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          children: [
            // ── Budget Section ──
            _BudgetSection(
              budget: _budget,
              estimatedCost: _estimatedCost,
              remaining: _remaining,
              placesCount: _places.length,
            ),
            SizedBox(height: 8.h),

            // ── Places List ──
            ...List.generate(
              _places.length,
              (index) =>
                  PlaceCardWidget(place: _places[index], index: index + 1),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Budget Section ───────────────────────────────────────────────────────────

class _BudgetSection extends StatelessWidget {
  final double budget;
  final double estimatedCost;
  final double remaining;
  final int placesCount;

  const _BudgetSection({
    required this.budget,
    required this.estimatedCost,
    required this.remaining,
    required this.placesCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16.r),
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 12.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        children: [
          // ── 3 Budget Cards ──
          Row(
            children: [
              // ── الميزانية (يمين) ──
              Expanded(
                child: _BudgetCard(
                  title: 'الميزانية',
                  amount: budget.toInt().toString(),
                  currency: 'جنيه مصري',
                  amountColor: AppColors.textDark,
                  backgroundColor: AppColors.primaryLight,
                  borderColor: AppColors.primary.withOpacity(0.3),
                  icon: Icons.account_balance_wallet_rounded,
                  iconColor: AppColors.primary,
                ),
              ),

              SizedBox(width: 10.w),

              // ── التكلفة التقريبية (وسط) ──
              Expanded(
                child: _BudgetCard(
                  title: 'التكلفة التقريبية',
                  amount: estimatedCost.toInt().toString(),
                  currency: 'جنيه مصري',
                  amountColor: Colors.orange.shade700,
                  backgroundColor: Colors.orange.withOpacity(0.08),
                  borderColor: Colors.orange.withOpacity(0.3),
                  icon: Icons.calculate_rounded,
                  iconColor: Colors.orange.shade700,
                ),
              ),

              SizedBox(width: 10.w),

              // ── المتبقي (يسار) ──
              Expanded(
                child: _BudgetCard(
                  title: 'المتبقي',
                  amount: remaining.toInt().toString(),
                  currency: 'جنيه مصري',
                  amountColor: remaining >= 0
                      ? Colors.green.shade600
                      : Colors.red,
                  backgroundColor: remaining >= 0
                      ? Colors.green.withOpacity(0.08)
                      : Colors.red.withOpacity(0.08),
                  borderColor: remaining >= 0
                      ? Colors.green.withOpacity(0.3)
                      : Colors.red.withOpacity(0.3),
                  icon: remaining >= 0
                      ? Icons.savings_rounded
                      : Icons.warning_rounded,
                  iconColor: remaining >= 0
                      ? Colors.green.shade600
                      : Colors.red,
                ),
              ),
            ],
          ),

          SizedBox(height: 14.h),

          // ── Places Count Label ──
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.primary.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.location_on_rounded,
                  color: AppColors.primary,
                  size: 16.sp,
                ),
                SizedBox(width: 6.w),
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textDark,
                    ),
                    children: [
                      const TextSpan(text: 'تم تحديد '),
                      TextSpan(
                        text: '$placesCount',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                          fontSize: 14.sp,
                        ),
                      ),
                      const TextSpan(text: ' موقع سياحي يناسب ميزانيتك'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Budget Card ──────────────────────────────────────────────────────────────

class _BudgetCard extends StatelessWidget {
  final String title;
  final String amount;
  final String currency;
  final Color amountColor;
  final Color backgroundColor;
  final Color borderColor;
  final IconData icon;
  final Color iconColor;

  const _BudgetCard({
    required this.title,
    required this.amount,
    required this.currency,
    required this.amountColor,
    required this.backgroundColor,
    required this.borderColor,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ── Icon ──
          Icon(icon, color: iconColor, size: 22.sp),

          SizedBox(height: 6.h),

          // ── Title ──
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11.sp,
              color: AppColors.textLight,
              fontWeight: FontWeight.w500,
            ),
          ),

          SizedBox(height: 4.h),

          // ── Amount ──
          Text(
            amount,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
              color: amountColor,
            ),
          ),

          SizedBox(height: 2.h),

          // ── Currency ──
          Text(
            currency,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10.sp, color: AppColors.textLight),
          ),
        ],
      ),
    );
  }
}
