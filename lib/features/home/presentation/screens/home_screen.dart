import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_cairo_trip/core/constants/app_strings.dart';
import 'package:your_cairo_trip/features/places/presentation/screens/places_list_screen.dart';
import '../../../../core/constants/app_colors.dart';
import '../../data/models/place_model.dart';
import '../widgets/top_bar_widget.dart';
import '../widgets/image_carousel_widget.dart';
import '../widgets/badge_widget.dart';
import '../widgets/headline_widget.dart';
import '../widgets/budget_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _budgetController = TextEditingController(
    text: AppStrings.budgetHint,
  );

  final List<PlaceModel> _places = PlacesData.cairoPlaces;

  @override
  void dispose() {
    _budgetController.dispose();
    super.dispose();
  }

  void _onDiscover() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PlacesListScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Stack(
          children: [
            // ─────────────────────────────────────
            // 🕌 Background Mosque Image
            // ─────────────────────────────────────
            Positioned.fill(
              child: Opacity(
                opacity: 0.26,
                child: Image.asset(
                  'assets/images/background_mosque.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // ─────────────────────────────────────
            // Main Content
            // ─────────────────────────────────────
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: Column(
                  children: [
                    // ── Top Bar ──
                    const TopBarWidget(),

                    // ── Scrollable Body ──
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Image Slider
                            ImageCarouselWidget(places: _places),

                            SizedBox(height: 20.h),

                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Badge
                                  const BadgeWidget(),

                                  SizedBox(height: 12.h),

                                  // Headline
                                  const HeadlineWidget(),

                                  SizedBox(height: 20.h),

                                  // Budget Card
                                  BudgetCardWidget(
                                    budgetController: _budgetController,
                                    onDiscover: _onDiscover,
                                  ),

                                  SizedBox(height: 24.h),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
