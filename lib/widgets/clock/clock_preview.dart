import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:widget_toolbox/shared/models/widget_config.dart';

/// Renders a visual preview of the clock widget matching the UI spec.
/// Used on both the preview screen and the live preview in customization.
class ClockPreview extends StatelessWidget {
  const ClockPreview({super.key, required this.config, this.overrideTime});

  final ClockWidgetConfig config;

  /// If null, uses a static demo time (10:42).
  final DateTime? overrideTime;

  @override
  Widget build(BuildContext context) {
    final pal = kPalettes[config.paletteIndex];
    final font = kFonts[config.fontIndex];
    final time = overrideTime ?? DateTime(2024, 3, 18, 10, 42);

    final dim = switch (config.size) {
      WidgetSize.small => 130.0,
      WidgetSize.medium => 160.0,
      WidgetSize.large => 200.0,
    };

    return Container(
      width: dim,
      height: dim,
      decoration: BoxDecoration(
        color: pal.bg,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF2A2A3A)),
        boxShadow: [
          BoxShadow(
            color: pal.primary.withAlpha(51),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: switch (config.style) {
        ClockStyle.digitalMinimal => _DigitalMinimal(
          time: time,
          pal: pal,
          font: font,
          show24h: config.show24h,
          showDate: config.showDate,
          size: config.size,
        ),
        ClockStyle.digitalBold => _DigitalBold(
          time: time,
          pal: pal,
          font: font,
          show24h: config.show24h,
          showDate: config.showDate,
          size: config.size,
        ),
        ClockStyle.analogClean => _AnalogClean(
          time: time,
          pal: pal,
          size: config.size,
          showDate: config.showDate,
        ),
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Digital Minimal
// ---------------------------------------------------------------------------

class _DigitalMinimal extends StatelessWidget {
  const _DigitalMinimal({
    required this.time,
    required this.pal,
    required this.font,
    required this.show24h,
    required this.showDate,
    required this.size,
  });

  final DateTime time;
  final WidgetPalette pal;
  final String font;
  final bool show24h;
  final bool showDate;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final hourStr = show24h
        ? time.hour.toString().padLeft(2, '0')
        : (time.hour % 12 == 0 ? 12 : time.hour % 12).toString().padLeft(
            2,
            '0',
          );
    final minStr = time.minute.toString().padLeft(2, '0');
    final timeText = '$hourStr:$minStr';
    final dateLine = _dateLine(time);
    final fontSize = size == WidgetSize.small ? 28.0 : 36.0;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          timeText,
          style: TextStyle(
            color: pal.text,
            fontSize: fontSize,
            fontWeight: FontWeight.w200,
            letterSpacing: 2,
            fontFamily: font,
          ),
        ),
        if (showDate) ...[
          const SizedBox(height: 4),
          Text(
            dateLine,
            style: TextStyle(
              color: pal.primary,
              fontSize: 12,
              fontFamily: font,
            ),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Digital Bold
// ---------------------------------------------------------------------------

class _DigitalBold extends StatelessWidget {
  const _DigitalBold({
    required this.time,
    required this.pal,
    required this.font,
    required this.show24h,
    required this.showDate,
    required this.size,
  });

  final DateTime time;
  final WidgetPalette pal;
  final String font;
  final bool show24h;
  final bool showDate;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final hourStr = show24h
        ? time.hour.toString().padLeft(2, '0')
        : (time.hour % 12 == 0 ? 12 : time.hour % 12).toString().padLeft(
            2,
            '0',
          );
    final minStr = time.minute.toString().padLeft(2, '0');
    final fontSize = size == WidgetSize.small ? 34.0 : 44.0;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$hourStr:$minStr',
          style: TextStyle(
            color: pal.text,
            fontSize: fontSize,
            fontWeight: FontWeight.w800,
            fontFamily: font,
          ),
        ),
        if (showDate) ...[
          const SizedBox(height: 2),
          Text(
            _dateLine(time),
            style: TextStyle(
              color: pal.primary,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              fontFamily: font,
            ),
          ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Analog Clean
// ---------------------------------------------------------------------------

class _AnalogClean extends StatelessWidget {
  const _AnalogClean({
    required this.time,
    required this.pal,
    required this.size,
    required this.showDate,
  });

  final DateTime time;
  final WidgetPalette pal;
  final WidgetSize size;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final dim = size == WidgetSize.small ? 130.0 : 160.0;
    return SizedBox(
      width: dim,
      height: dim,
      child: CustomPaint(
        painter: _AnalogPainter(time: time, pal: pal),
        child: showDate
            ? Align(
                alignment: const Alignment(0, 0.6),
                child: Text(
                  _dateLine(time),
                  style: TextStyle(color: pal.primary, fontSize: 9),
                ),
              )
            : null,
      ),
    );
  }
}

class _AnalogPainter extends CustomPainter {
  _AnalogPainter({required this.time, required this.pal});

  final DateTime time;
  final WidgetPalette pal;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = math.min(cx, cy) * 0.78;

    // Face
    final facePaint = Paint()..color = pal.primary.withAlpha(20);
    canvas.drawCircle(Offset(cx, cy), r, facePaint);

    // Hour ticks
    final tickPaint = Paint()
      ..color = pal.text.withAlpha(60)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 12; i++) {
      final angle = i * (math.pi * 2 / 12) - math.pi / 2;
      final outer = Offset(cx + math.cos(angle) * r, cy + math.sin(angle) * r);
      final inner = Offset(
        cx + math.cos(angle) * (r - 8),
        cy + math.sin(angle) * (r - 8),
      );
      canvas.drawLine(inner, outer, tickPaint);
    }

    // Hour hand
    final hourAngle =
        ((time.hour % 12) + time.minute / 60) / 12 * math.pi * 2 - math.pi / 2;
    _drawHand(canvas, cx, cy, hourAngle, r * 0.5, 3.5, pal.text);

    // Minute hand
    final minAngle = time.minute / 60 * math.pi * 2 - math.pi / 2;
    _drawHand(canvas, cx, cy, minAngle, r * 0.72, 2.5, pal.text);

    // Center dot
    final dotPaint = Paint()..color = pal.primary;
    canvas.drawCircle(Offset(cx, cy), 4, dotPaint);
  }

  void _drawHand(
    Canvas canvas,
    double cx,
    double cy,
    double angle,
    double length,
    double width,
    Color color,
  ) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(cx, cy),
      Offset(cx + math.cos(angle) * length, cy + math.sin(angle) * length),
      paint,
    );
  }

  @override
  bool shouldRepaint(_AnalogPainter old) => old.time != time || old.pal != pal;
}

// ---------------------------------------------------------------------------
// Shared helper
// ---------------------------------------------------------------------------

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String _dateLine(DateTime dt) =>
    '${_weekdays[dt.weekday - 1]}, ${_months[dt.month - 1]} ${dt.day}';
