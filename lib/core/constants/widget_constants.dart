class WidgetIds {
  WidgetIds._();

  static const clock = 'clock';
  static const countdown = 'countdown';
  static const notes = 'notes';
  static const battery = 'battery';
  static const habit = 'habit';
  static const quotes = 'quotes';
  static const pomodoro = 'pomodoro';
  static const photo = 'photo';
  static const calendar = 'calendar';
  static const shortcuts = 'shortcuts';
}

/// Keys used when writing data via home_widget's saveWidgetData.
class HomeWidgetKeys {
  HomeWidgetKeys._();

  // Clock
  static const clockStyle = 'clock_style';
  static const clockPalette = 'clock_palette';
  static const clockFont = 'clock_font';
  static const clockSize = 'clock_size';
  static const clockShow24h = 'clock_show_24h';
  static const clockShowDate = 'clock_show_date';
}

/// iOS widget extension app group identifier.
/// Must match the App Group capability on both Runner + WidgetExtension targets.
const String iOSAppGroupId = 'group.com.nistruct.app-tb';

/// Android widget provider class names.
const String androidClockWidgetProvider = 'com.example.app.ClockWidgetProvider';
