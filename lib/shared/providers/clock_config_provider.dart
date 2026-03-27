import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget_toolbox/shared/models/widget_config.dart';
import 'package:widget_toolbox/shared/services/home_widget_service.dart';

class ClockConfigNotifier extends Notifier<ClockWidgetConfig> {
  @override
  ClockWidgetConfig build() {
    _load();
    return const ClockWidgetConfig();
  }

  Future<void> _load() async {
    state = await HomeWidgetService.instance.loadClockConfig();
  }

  Future<void> update(ClockWidgetConfig config) async {
    state = config;
    await HomeWidgetService.instance.saveClockConfig(config);
  }
}

final clockConfigProvider =
    NotifierProvider<ClockConfigNotifier, ClockWidgetConfig>(
      ClockConfigNotifier.new,
    );
