abstract class PartnerRepositoryBase {
  // Lifecycle / bootstrap
  Future<void> init();

  // Dashboard numbers
  Future<int> getBookingsCount();
  Future<double> getAverageRating();

  // Listings / Packages
  Future<List<Map<String, dynamic>>> getListings({int limit = 20, int offset = 0});

  // Calendar & availability
  Future<List<Map<String, dynamic>>> getAvailability({DateTime? from, DateTime? to});

  // Bookings
  Future<List<Map<String, dynamic>>> getBookings({int limit = 20, int offset = 0});
}
