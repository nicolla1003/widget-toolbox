import 'dart:convert';

import 'package:home_widget/home_widget.dart';
import 'package:widget_toolbox/core/constants/widget_constants.dart';
import 'package:widget_toolbox/shared/models/widget_config.dart';

/// Central bridge between the Flutter app and native widget extensions.
///
/// Wraps the [home_widget] package and provides typed save/update methods
/// for each widget type.  Call [init] once on app start.
class HomeWidgetService {
  HomeWidgetService._();

  static final HomeWidgetService instance = HomeWidgetService._();

  Future<void> init() async {
    await HomeWidget.setAppGroupId(iOSAppGroupId);
  }

  // ---------------------------------------------------------------------------
  // Clock widget
  // ---------------------------------------------------------------------------

  Future<void> saveClockConfig(ClockWidgetConfig config) async {
    final map = config.toMap();
    await HomeWidget.saveWidgetData<int>(
      HomeWidgetKeys.clockPalette,
      map['paletteIndex'] as int,
    );
    await HomeWidget.saveWidgetData<int>(
      HomeWidgetKeys.clockFont,
      map['fontIndex'] as int,
    );
    await HomeWidget.saveWidgetData<int>(
      HomeWidgetKeys.clockSize,
      map['size'] as int,
    );
    await HomeWidget.saveWidgetData<int>(
      HomeWidgetKeys.clockStyle,
      map['style'] as int,
    );
    await HomeWidget.saveWidgetData<bool>(
      HomeWidgetKeys.clockShow24h,
      map['show24h'] as bool,
    );
    await HomeWidget.saveWidgetData<bool>(
      HomeWidgetKeys.clockShowDate,
      map['showDate'] as bool,
    );

    await _updateWidget(androidClockWidgetProvider);
  }

  Future<ClockWidgetConfig> loadClockConfig() async {
    final raw = {
      'paletteIndex': await HomeWidget.getWidgetData<int>(
        HomeWidgetKeys.clockPalette,
        defaultValue: 0,
      ),
      'fontIndex': await HomeWidget.getWidgetData<int>(
        HomeWidgetKeys.clockFont,
        defaultValue: 0,
      ),
      'size': await HomeWidget.getWidgetData<int>(
        HomeWidgetKeys.clockSize,
        defaultValue: 1,
      ),
      'style': await HomeWidget.getWidgetData<int>(
        HomeWidgetKeys.clockStyle,
        defaultValue: 0,
      ),
      'show24h': await HomeWidget.getWidgetData<bool>(
        HomeWidgetKeys.clockShow24h,
        defaultValue: false,
      ),
      'showDate': await HomeWidget.getWidgetData<bool>(
        HomeWidgetKeys.clockShowDate,
        defaultValue: true,
      ),
    };
    return ClockWidgetConfig.fromMap(Map<String, dynamic>.from(raw));
  }

  // ---------------------------------------------------------------------------
  // Generic helpers
  // ---------------------------------------------------------------------------

  /// Triggers an update for the given Android widget provider class name.
  /// On iOS, WidgetKit refreshes automatically via timeline entries.
  Future<void> _updateWidget(String androidProviderClassName) async {
    await HomeWidget.updateWidget(
      androidName: androidProviderClassName,
      qualifiedAndroidName: androidProviderClassName,
      iOSName: 'ClockWidget',
    );
  }

  Future<void> saveRaw<T>(String key, T value) =>
      HomeWidget.saveWidgetData<T>(key, value);

  Future<T?> loadRaw<T>(String key, {T? defaultValue}) =>
      HomeWidget.getWidgetData<T>(key, defaultValue: defaultValue);

  /// Encodes arbitrary data as JSON and stores it under [key].
  Future<void> saveJson(String key, Object data) =>
      HomeWidget.saveWidgetData<String>(key, jsonEncode(data));

  Future<Map<String, dynamic>?> loadJson(String key) async {
    final raw = await HomeWidget.getWidgetData<String>(key);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }
}
