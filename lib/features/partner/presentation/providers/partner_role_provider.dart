import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../shared/models/partner_role.dart';

class PartnerRoleNotifier extends Notifier<PartnerRole?> {
  static const _key = 'partnerRole';

  @override
  PartnerRole? build() {
    _restore();
    return null; // not a partner until selected
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    state = PartnerRoleX.fromStorage(raw);
  }

  Future<void> setRole(PartnerRole? role) async {
    state = role;
    final prefs = await SharedPreferences.getInstance();
    if (role == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setString(_key, role.storageCode);
    }
  }
}

final partnerRoleProvider = NotifierProvider<PartnerRoleNotifier, PartnerRole?>(
  PartnerRoleNotifier.new,
);
