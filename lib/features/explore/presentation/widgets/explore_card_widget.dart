import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../places/data/model/place_item_model.dart';
import 'explore_image_section_widget.dart';
import 'explore_content_section_widget.dart';

class ExploreCardWidget extends StatelessWidget {
  final PlaceItemModel place;
  final int index;
  final bool isFavourite;
  final VoidCallback onFavouriteToggle;

  const ExploreCardWidget({
    super.key,
    required this.place,
    required this.index,
    required this.isFavourite,
    required this.onFavouriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15.r,
            spreadRadius: 2.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Image Section ──
          ExploreImageSectionWidget(
            imageUrl: place.imageUrl,
            index: index,
            isFavourite: isFavourite,
            onFavouriteToggle: onFavouriteToggle,
          ),

          // ── Content Section ──
          ExploreContentSectionWidget(place: place),
        ],
      ),
    );
  }
}
