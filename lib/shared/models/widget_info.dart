import 'package:widget_toolbox/core/constants/widget_constants.dart';

class WidgetInfo {
  const WidgetInfo({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    required this.isPremium,
    required this.sizes,
  });

  final String id;
  final String name;
  final String icon;
  final String description;
  final bool isPremium;
  final List<String> sizes; // 'S', 'M', 'L'
}

const List<WidgetInfo> kWidgets = [
  WidgetInfo(
    id: WidgetIds.clock,
    name: 'Clock',
    icon: '🕐',
    description: 'Multiple styles',
    isPremium: false,
    sizes: ['S', 'M'],
  ),
  WidgetInfo(
    id: WidgetIds.countdown,
    name: 'Countdown',
    icon: '⏳',
    description: 'Days until your date',
    isPremium: false,
    sizes: ['S', 'M'],
  ),
  WidgetInfo(
    id: WidgetIds.notes,
    name: 'Quick Notes',
    icon: '📝',
    description: 'Sticky on home screen',
    isPremium: false,
    sizes: ['S', 'M', 'L'],
  ),
  WidgetInfo(
    id: WidgetIds.battery,
    name: 'Battery',
    icon: '🔋',
    description: 'Level & status',
    isPremium: false,
    sizes: ['S'],
  ),
  WidgetInfo(
    id: WidgetIds.habit,
    name: 'Habit Tracker',
    icon: '✅',
    description: 'Weekly check-ins',
    isPremium: true,
    sizes: ['M', 'L'],
  ),
  WidgetInfo(
    id: WidgetIds.quotes,
    name: 'Quotes',
    icon: '💬',
    description: 'Daily motivation',
    isPremium: true,
    sizes: ['S', 'M'],
  ),
  WidgetInfo(
    id: WidgetIds.pomodoro,
    name: 'Pomodoro',
    icon: '🍅',
    description: 'Focus timer',
    isPremium: true,
    sizes: ['S', 'M'],
  ),
  WidgetInfo(
    id: WidgetIds.photo,
    name: 'Photo Frame',
    icon: '🖼️',
    description: 'Your favorite photo',
    isPremium: true,
    sizes: ['S', 'M', 'L'],
  ),
  WidgetInfo(
    id: WidgetIds.calendar,
    name: 'Calendar',
    icon: '📅',
    description: 'Upcoming events',
    isPremium: true,
    sizes: ['M', 'L'],
  ),
  WidgetInfo(
    id: WidgetIds.shortcuts,
    name: 'Shortcuts',
    icon: '⚡',
    description: 'Quick app launch',
    isPremium: true,
    sizes: ['S', 'M'],
  ),
];
