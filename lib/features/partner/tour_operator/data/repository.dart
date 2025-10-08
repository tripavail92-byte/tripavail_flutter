import '../../shared/data/partner_repository_base.dart';

class TourOperatorRepository implements PartnerRepositoryBase {
  @override
  Future<void> init() async {}

  @override
  Future<double> getAverageRating() async => 4.9;

  @override
  Future<int> getBookingsCount() async => 18;

  @override
  Future<List<Map<String, dynamic>>> getListings({int limit = 20, int offset = 0}) async => const [];

  @override
  Future<List<Map<String, dynamic>>> getAvailability({DateTime? from, DateTime? to}) async => const [];

  @override
  Future<List<Map<String, dynamic>>> getBookings({int limit = 20, int offset = 0}) async => const [];
}
