import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../widgets/booking_header_widget.dart';
import '../widgets/booking_calendar_widget.dart';
import '../widgets/booking_footer_widget.dart';

class BookingScreen extends StatefulWidget {
  final String placeName;
  final String placeImage;

  const BookingScreen({
    super.key,
    required this.placeName,
    required this.placeImage,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime _selectedDate = DateTime.now();
  DateTime _focusedMonth = DateTime.now();
  int _personCount = 2;

  void _onDateSelected(DateTime date) => setState(() => _selectedDate = date);

  void _onPreviousMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
    });
  }

  void _onNextMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1);
    });
  }

  void _incrementPerson() => setState(() => _personCount++);

  void _decrementPerson() {
    if (_personCount > 1) setState(() => _personCount--);
  }

  void _onConfirm() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        behavior: SnackBarBehavior.floating,
        content: Text(
          '✅ تم تأكيد الحجز بنجاح!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        // ✅ خلفية فاتحة زي الصورة
        backgroundColor: const Color(0xFFF5F5F5),

        // ── AppBar ──
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          elevation: 0,
          centerTitle: true,
          title: Text(
            AppStrings.bookTrip,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.white,
              size: 20.sp,
            ),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20.r)),
          ),
        ),

        // ── Body ──
        body: SingleChildScrollView(
          padding: EdgeInsets.all(16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8.h),

              // ── Header ──
              BookingHeaderWidget(
                placeName: widget.placeName,
                placeImage: widget.placeImage,
              ),

              SizedBox(height: 20.h),

              // ── Calendar ──
              BookingCalendarWidget(
                focusedMonth: _focusedMonth,
                selectedDate: _selectedDate,
                onDateSelected: _onDateSelected,
                onPreviousMonth: _onPreviousMonth,
                onNextMonth: _onNextMonth,
              ),

              SizedBox(height: 20.h),

              // ── Footer ──
              BookingFooterWidget(
                personCount: _personCount,
                onIncrement: _incrementPerson,
                onDecrement: _decrementPerson,
                onConfirm: _onConfirm,
              ),

              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }
}
