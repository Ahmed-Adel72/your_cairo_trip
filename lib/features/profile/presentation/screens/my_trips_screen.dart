import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/trip_model.dart';
import '../widgets/trip_card_widget.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<TripModel> get _completedTrips =>
      TripsData.myTrips.where((t) => t.status == TripStatus.completed).toList();

  List<TripModel> get _upcomingTrips =>
      TripsData.myTrips.where((t) => t.status == TripStatus.upcoming).toList();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // ── Rating Dialog ──
  void _showRatingDialog(BuildContext context, TripModel trip, int tripIndex) {
    double selectedRating = trip.rating ?? 0;

    showDialog(
      context: context,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20.r),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ── Place Image ──
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.asset(
                      trip.imageUrl,
                      height: 120.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 120.h,
                        color: const Color(0xFFE8D5B0),
                        child: const Center(
                          child: Icon(Icons.image_not_supported),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  Text(
                    'قيّم رحلتك إلى',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textLight,
                    ),
                  ),

                  SizedBox(height: 4.h),

                  Text(
                    trip.placeName,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),

                  SizedBox(height: 16.h),

                  // ── Stars ──
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (i) {
                      return GestureDetector(
                        onTap: () {
                          setDialogState(() => selectedRating = i + 1.0);
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                          child: Icon(
                            i < selectedRating
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: AppColors.primary,
                            size: 36.sp,
                          ),
                        ),
                      );
                    }),
                  ),

                  SizedBox(height: 8.h),

                  Text(
                    _getRatingLabel(selectedRating),
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  // ── Confirm Button ──
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          TripsData.myTrips[tripIndex].rating = selectedRating;
                        });
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: AppColors.primary,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            content: Text(
                              '✅ تم حفظ تقييمك بنجاح!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child: Text(
                        'حفظ التقييم',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String _getRatingLabel(double rating) {
    if (rating == 0) return 'اختر تقييمك';
    if (rating == 1) return '😞 سيء';
    if (rating == 2) return '😐 مقبول';
    if (rating == 3) return '🙂 جيد';
    if (rating == 4) return '😊 جيد جداً';
    return '🤩 ممتاز';
  }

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
            'رحلاتي',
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

          // ── Tab Bar ──
          bottom: TabBar(
            controller: _tabController,
            indicatorColor: AppColors.white,
            indicatorWeight: 3,
            labelColor: AppColors.white,
            unselectedLabelColor: AppColors.white.withOpacity(0.6),
            labelStyle: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
            tabs: [
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle_outline_rounded, size: 18.sp),
                    SizedBox(width: 6.w),
                    Text('المكتملة (${_completedTrips.length})'),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.upcoming_outlined, size: 18.sp),
                    SizedBox(width: 6.w),
                    Text('القادمة (${_upcomingTrips.length})'),
                  ],
                ),
              ),
            ],
          ),
        ),

        body: TabBarView(
          controller: _tabController,
          children: [
            // ── Completed Trips ──
            _buildTripsList(trips: _completedTrips, isCompleted: true),

            // ── Upcoming Trips ──
            _buildTripsList(trips: _upcomingTrips, isCompleted: false),
          ],
        ),
      ),
    );
  }

  Widget _buildTripsList({
    required List<TripModel> trips,
    required bool isCompleted,
  }) {
    if (trips.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isCompleted
                  ? Icons.check_circle_outline_rounded
                  : Icons.upcoming_outlined,
              color: AppColors.textLight,
              size: 60.sp,
            ),
            SizedBox(height: 16.h),
            Text(
              isCompleted ? 'لا توجد رحلات مكتملة' : 'لا توجد رحلات قادمة',
              style: TextStyle(fontSize: 16.sp, color: AppColors.textLight),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16.r),
      itemCount: trips.length,
      itemBuilder: (context, index) {
        final globalIndex = TripsData.myTrips.indexOf(trips[index]);
        return TripCardWidget(
          trip: trips[index],
          isCompleted: isCompleted,
          onRate: isCompleted
              ? () => _showRatingDialog(context, trips[index], globalIndex)
              : null,
        );
      },
    );
  }
}
