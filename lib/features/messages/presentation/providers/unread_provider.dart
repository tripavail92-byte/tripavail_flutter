import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A simple persisted unread messages counter.
class UnreadMessagesCount extends Notifier<int> {
  static const _prefsKey = 'ta_unread_messages';

  @override
  int build() {
    // Load persisted value asynchronously; default to 0 immediately.
    _load();
    return 0;
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getInt(_prefsKey) ?? 0;
    if (value != state) state = value;
  }

  Future<void> setCount(int value) async {
    state = value.clamp(0, 9999);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKey, state);
  }

  Future<void> clear() => setCount(0);

  Future<void> increment([int delta = 1]) => setCount(state + delta);

  Future<void> decrement([int delta = 1]) => setCount(state - delta);
}

final unreadMessagesCountProvider =
    NotifierProvider<UnreadMessagesCount, int>(UnreadMessagesCount.new);
