import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/user_profile.dart';
import '../data/models/booking.dart';

class ProfileRepository {
  static const _prefsKey = 'ta_user_profile';

  Future<UserProfile> fetchProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_prefsKey);
    if (raw != null) {
      try {
        final map = jsonDecode(raw) as Map<String, dynamic>;
        return UserProfile.fromJson(map);
      } catch (_) {
        // fall through to default
      }
    }
    // default profile for first run
    await Future.delayed(const Duration(milliseconds: 150));
    final profile = const UserProfile(
      id: 'u1',
      name: 'Maria Rodriguez',
      email: 'maria.rodriguez@gmail.com',
      phoneNumber: '+92 300 1234567',
      fullLocation: 'Lahore, Pakistan',
      avatar: '',
      bio: 'Travel enthusiast exploring the world, one destination at a time 🌍✈️',
    );
    await saveProfile(profile);
    return profile;
  }

  Future<void> saveProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, jsonEncode(profile.toJson()));
  }

  Future<List<Booking>> fetchBookings() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const [Booking('b1')];
  }
}
