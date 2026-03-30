import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../places/data/model/place_item_model.dart';
import '../../../places/presentation/widgets/place_details_bottom_sheet.dart';
import '../../../booking/presentation/screens/booking_screen.dart';
import '../../../places/presentation/widgets/free_badge_widget.dart';
import '../../../places/presentation/widgets/description_box_widget.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  // ── Sample Favourites Data ──
  final List<PlaceItemModel> _favourites = [
    PlacesListData.cairoPlaces[0],
    PlacesListData.cairoPlaces[2],
    PlacesListData.cairoPlaces[4],
  ];

  void _removeFavourite(int index) {
    setState(() => _favourites.removeAt(index));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        content: Text(
          '❌ تم الحذف من المفضلة',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 13.sp),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 0,
          centerTitle: true,
          title: Text(
            'المفضلة',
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

        body: _favourites.isEmpty
            ? _buildEmptyState()
            : ListView.builder(
                padding: EdgeInsets.all(16.r),
                itemCount: _favourites.length,
                itemBuilder: (context, index) {
                  return _FavouriteCard(
                    place: _favourites[index],
                    onRemove: () => _removeFavourite(index),
                  );
                },
              ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border_rounded,
            color: AppColors.textLight,
            size: 70.sp,
          ),
          SizedBox(height: 16.h),
          Text(
            'لا توجد أماكن في المفضلة',
            style: TextStyle(fontSize: 16.sp, color: AppColors.textLight),
          ),
          SizedBox(height: 8.h),
          Text(
            'أضف أماكنك المفضلة من صفحة الاستكشاف',
            style: TextStyle(fontSize: 13.sp, color: AppColors.textLight),
          ),
        ],
      ),
    );
  }
}

// ─── Favourite Card ───────────────────────────────────────────────────────────

class _FavouriteCard extends StatelessWidget {
  final PlaceItemModel place;
  final VoidCallback onRemove;

  const _FavouriteCard({required this.place, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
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
          // ── Image ──
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                child: Image.asset(
                  place.imageUrl,
                  height: 160.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 160.h,
                    color: const Color(0xFFE8D5B0),
                    child: const Center(
                      child: Icon(
                        Icons.image_not_supported,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),

              // ── Remove Favourite Button ──
              Positioned(
                top: 10.h,
                left: 10.w,
                child: GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    width: 38.w,
                    height: 38.h,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.4),
                          blurRadius: 8.r,
                          offset: Offset(0, 2.h),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        Icons.favorite_rounded,
                        color: AppColors.white,
                        size: 20.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // ── Content ──
          Padding(
            padding: EdgeInsets.all(14.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + Location
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        place.title,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    GestureDetector(
                      onTap: () => PlaceDetailsBottomSheet.show(context, place),
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            color: AppColors.primary,
                            size: 16.sp,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            'تفاصيل',
                            style: TextStyle(
                              fontSize: 13.sp,
                              color: AppColors.primary,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 8.h),

                // Stars + Badge
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    FreeBadgeWidget(isFree: place.isFree),
                    Row(
                      children: List.generate(5, (i) {
                        return Icon(
                          i < 4
                              ? Icons.star_rounded
                              : Icons.star_outline_rounded,
                          color: AppColors.primary,
                          size: 18.sp,
                        );
                      }),
                    ),
                  ],
                ),

                SizedBox(height: 10.h),

                // Book Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookingScreen(
                            placeName: place.title,
                            placeImage: place.imageUrl,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.white,
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 0,
                    ),
                    icon: Icon(Icons.add_circle_outline_rounded, size: 18.sp),
                    label: Text(
                      'احجز رحلتك',
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 10.h),

                // Description
                DescriptionBoxWidget(description: place.description),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
