import 'package:flutter/material.dart';
import 'package:widget_toolbox/core/constants/widget_constants.dart';
import 'package:widget_toolbox/core/theme/app_theme.dart';
import 'package:widget_toolbox/shared/models/widget_config.dart';
import 'package:widget_toolbox/shared/models/widget_info.dart';
import 'package:widget_toolbox/widgets/clock/clock_customize_screen.dart';
import 'package:widget_toolbox/widgets/clock/clock_preview.dart';

/// Generic preview screen — shows a palette-tinted preview and a
/// "Customize Widget" CTA that routes to the widget-specific editor.
class WidgetPreviewScreen extends StatefulWidget {
  const WidgetPreviewScreen({super.key, required this.info});

  final WidgetInfo info;

  @override
  State<WidgetPreviewScreen> createState() => _WidgetPreviewScreenState();
}

class _WidgetPreviewScreenState extends State<WidgetPreviewScreen> {
  int _paletteIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pal = kPalettes[_paletteIndex];

    return Scaffold(
      appBar: AppBar(title: Text(widget.info.name)),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 32),

          // Preview
          Center(
            child: widget.info.id == WidgetIds.clock
                ? ClockPreview(
                    config: ClockWidgetConfig(paletteIndex: _paletteIndex),
                  )
                : _GenericPreview(info: widget.info, pal: pal),
          ),

          const SizedBox(height: 16),
          Text(
            widget.info.description,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          // Size chips
          Center(
            child: Wrap(
              spacing: 8,
              children: widget.info.sizes
                  .map(
                    (s) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Text(
                        s == 'S'
                            ? 'Small'
                            : s == 'M'
                            ? 'Medium'
                            : 'Large',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 32),

          // Quick palette
          const Text(
            'QUICK PALETTE',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < kPalettes.length; i++)
                GestureDetector(
                  onTap: () => setState(() => _paletteIndex = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: kPalettes[i].bg,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: _paletteIndex == i
                            ? kPalettes[i].primary
                            : AppColors.border,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: kPalettes[i].primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 24),

          // Customize
          OutlinedButton(
            onPressed: () => _openCustomize(context),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.border),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Customize Widget →',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 10),

          FilledButton(
            onPressed: () => _openCustomize(context),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.accent,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Add to Home Screen',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  void _openCustomize(BuildContext context) {
    if (widget.info.id == WidgetIds.clock) {
      Navigator.pushNamed(context, ClockCustomizeScreen.routeName);
    }
    // Other widgets will route here as they're built
  }
}

class _GenericPreview extends StatelessWidget {
  const _GenericPreview({required this.info, required this.pal});

  final WidgetInfo info;
  final WidgetPalette pal;

  @override
  Widget build(BuildContext context) => Container(
    width: 160,
    height: 160,
    decoration: BoxDecoration(
      color: pal.bg,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: AppColors.border),
      boxShadow: [
        BoxShadow(
          color: pal.primary.withAlpha(51),
          blurRadius: 32,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    alignment: Alignment.center,
    child: Text(info.icon, style: const TextStyle(fontSize: 48)),
  );
}
