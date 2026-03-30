enum TripStatus { completed, upcoming }

class TripModel {
  final String placeName;
  final String imageUrl;
  final String date;
  final int personCount;
  final String price;
  final TripStatus status;
  double? rating;

  TripModel({
    required this.placeName,
    required this.imageUrl,
    required this.date,
    required this.personCount,
    required this.price,
    required this.status,
    this.rating,
  });
}

// ─── Static Data ──────────────────────────────────────────────────────────────

class TripsData {
  TripsData._();

  static List<TripModel> myTrips = [
    // ── Completed ──
    TripModel(
      placeName: 'أهرامات الجيزة',
      imageUrl: 'assets/images/pyramids.jpg',
      date: '15 يناير 2025',
      personCount: 3,
      price: '450 EGP',
      status: TripStatus.completed,
      rating: 4,
    ),
    TripModel(
      placeName: 'المتحف المصري',
      imageUrl: 'assets/images/the_Grand_Egyptian_Museum.jpg',
      date: '20 فبراير 2025',
      personCount: 2,
      price: '400 EGP',
      status: TripStatus.completed,
      rating: 5,
    ),
    TripModel(
      placeName: 'خان الخليلي',
      imageUrl: 'assets/images/khaan.jpg',
      date: '10 مارس 2025',
      personCount: 4,
      price: 'مجاني',
      status: TripStatus.completed,
      rating: null,
    ),

    // ── Upcoming ──
    TripModel(
      placeName: 'برج القاهرة',
      imageUrl: 'assets/images/cairo_tower.jpg',
      date: '5 أغسطس 2025',
      personCount: 2,
      price: '300 EGP',
      status: TripStatus.upcoming,
    ),
    TripModel(
      placeName: 'الجامع الأزهر',
      imageUrl: 'assets/images/azhar.jpg',
      date: '20 سبتمبر 2025',
      personCount: 3,
      price: 'مجاني',
      status: TripStatus.upcoming,
    ),
  ];
}
