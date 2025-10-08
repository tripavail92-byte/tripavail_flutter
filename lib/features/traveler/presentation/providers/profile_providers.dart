import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/profile_repository.dart';
import '../../data/models/user_profile.dart';
import '../../data/models/booking.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository();
});

final userProfileProvider = FutureProvider<UserProfile>((ref) async {
  final repo = ref.watch(profileRepositoryProvider);
  return repo.fetchProfile();
});

final bookingsProvider = FutureProvider<List<Booking>>((ref) async {
  final repo = ref.watch(profileRepositoryProvider);
  return repo.fetchBookings();
});
