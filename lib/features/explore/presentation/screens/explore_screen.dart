import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../places/data/model/place_item_model.dart';
import '../widgets/explore_card_widget.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  // ── Favourites Set ──
  final Set<int> _favourites = {};

  void _toggleFavourite(int index) {
    setState(() {
      if (_favourites.contains(index)) {
        _favourites.remove(index);
      } else {
        _favourites.add(index);
      }
    });
  }

  static const List<PlaceItemModel> _places = PlacesListData.cairoPlaces;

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
          automaticallyImplyLeading: false,
          title: Text(
            'استكشاف الرحلات',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20.r)),
          ),
        ),

        body: ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          itemCount: _places.length,
          itemBuilder: (context, index) {
            return ExploreCardWidget(
              place: _places[index],
              index: index + 1,
              isFavourite: _favourites.contains(index),
              onFavouriteToggle: () => _toggleFavourite(index),
            );
          },
        ),
      ),
    );
  }
}
