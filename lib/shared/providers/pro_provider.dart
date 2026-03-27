import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kProKey = 'is_pro_unlocked';

class ProNotifier extends Notifier<bool> {
  @override
  bool build() {
    _load();
    return false;
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool(_kProKey) ?? false;
  }

  Future<void> unlock() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kProKey, true);
    state = true;
  }

  Future<void> restore() async => _load();
}

final proProvider = NotifierProvider<ProNotifier, bool>(ProNotifier.new);
