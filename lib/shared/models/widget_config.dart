import 'package:flutter/material.dart';

/// Available color palettes, matching the UI spec.
class WidgetPalette {
  const WidgetPalette({
    required this.name,
    required this.primary,
    required this.bg,
    required this.text,
  });

  final String name;
  final Color primary;
  final Color bg;
  final Color text;

  Map<String, dynamic> toMap() => {
    'name': name,
    'primary': primary.toARGB32(),
    'bg': bg.toARGB32(),
    'text': text.toARGB32(),
  };
}

const List<WidgetPalette> kPalettes = [
  WidgetPalette(
    name: 'Midnight',
    primary: Color(0xFF6C5CE7),
    bg: Color(0xFF0A0A1A),
    text: Color(0xFFFFFFFF),
  ),
  WidgetPalette(
    name: 'Ocean',
    primary: Color(0xFF0984E3),
    bg: Color(0xFF0A1628),
    text: Color(0xFFE0F0FF),
  ),
  WidgetPalette(
    name: 'Sunset',
    primary: Color(0xFFE17055),
    bg: Color(0xFF1A0A0A),
    text: Color(0xFFFFE0D6),
  ),
  WidgetPalette(
    name: 'Forest',
    primary: Color(0xFF00B894),
    bg: Color(0xFF0A1A14),
    text: Color(0xFFD6FFF0),
  ),
  WidgetPalette(
    name: 'Lavender',
    primary: Color(0xFFA29BFE),
    bg: Color(0xFF14101E),
    text: Color(0xFFE8E4FF),
  ),
  WidgetPalette(
    name: 'Minimal',
    primary: Color(0xFFCCCCCC),
    bg: Color(0xFFFFFFFF),
    text: Color(0xFF222222),
  ),
  WidgetPalette(
    name: 'Neon',
    primary: Color(0xFFFF00FF),
    bg: Color(0xFF0A0A14),
    text: Color(0xFFFF88FF),
  ),
  WidgetPalette(
    name: 'Earth',
    primary: Color(0xFFC4A35A),
    bg: Color(0xFF1A1408),
    text: Color(0xFFFFE8B8),
  ),
];

const List<String> kFonts = [
  'Inter',
  'Poppins',
  'JetBrains Mono',
  'Playfair Display',
];

enum WidgetSize { small, medium, large }

enum ClockStyle { digitalMinimal, digitalBold, analogClean }

/// Configuration for the Clock widget stored in SharedPreferences / home_widget.
class ClockWidgetConfig {
  const ClockWidgetConfig({
    this.paletteIndex = 0,
    this.fontIndex = 0,
    this.size = WidgetSize.medium,
    this.style = ClockStyle.digitalMinimal,
    this.show24h = false,
    this.showDate = true,
  });

  final int paletteIndex;
  final int fontIndex;
  final WidgetSize size;
  final ClockStyle style;
  final bool show24h;
  final bool showDate;

  ClockWidgetConfig copyWith({
    int? paletteIndex,
    int? fontIndex,
    WidgetSize? size,
    ClockStyle? style,
    bool? show24h,
    bool? showDate,
  }) => ClockWidgetConfig(
    paletteIndex: paletteIndex ?? this.paletteIndex,
    fontIndex: fontIndex ?? this.fontIndex,
    size: size ?? this.size,
    style: style ?? this.style,
    show24h: show24h ?? this.show24h,
    showDate: showDate ?? this.showDate,
  );

  Map<String, dynamic> toMap() => {
    'paletteIndex': paletteIndex,
    'fontIndex': fontIndex,
    'size': size.index,
    'style': style.index,
    'show24h': show24h,
    'showDate': showDate,
  };

  factory ClockWidgetConfig.fromMap(Map<String, dynamic> map) =>
      ClockWidgetConfig(
        paletteIndex: (map['paletteIndex'] as int?) ?? 0,
        fontIndex: (map['fontIndex'] as int?) ?? 0,
        size: WidgetSize.values[(map['size'] as int?) ?? 1],
        style: ClockStyle.values[(map['style'] as int?) ?? 0],
        show24h: (map['show24h'] as bool?) ?? false,
        showDate: (map['showDate'] as bool?) ?? true,
      );
}
