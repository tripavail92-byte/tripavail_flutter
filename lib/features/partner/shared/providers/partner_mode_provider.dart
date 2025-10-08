import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PartnerModeNotifier extends Notifier<bool> {
  @override
  bool build() {
    _restore();
    return false;
  }

  Future<void> _restore() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool('partnerMode') ?? false;
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('partnerMode', state);
  }

  void toggle() {
    state = !state;
    _persist();
  }
}

/// Controls Partner Mode for UI variations such as gradients/styling.
final partnerModeProvider = NotifierProvider<PartnerModeNotifier, bool>(
  PartnerModeNotifier.new,
);
