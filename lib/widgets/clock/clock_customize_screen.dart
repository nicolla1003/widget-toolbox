import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget_toolbox/core/theme/app_theme.dart';
import 'package:widget_toolbox/shared/models/widget_config.dart';
import 'package:widget_toolbox/shared/providers/clock_config_provider.dart';
import 'package:widget_toolbox/widgets/clock/clock_preview.dart';

class ClockCustomizeScreen extends ConsumerWidget {
  const ClockCustomizeScreen({super.key});

  static const routeName = '/clock/customize';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(clockConfigProvider);
    final notifier = ref.read(clockConfigProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Customize Clock')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Live preview
          _Section(
            child: Center(child: ClockPreview(config: config)),
          ),
          const SizedBox(height: 24),

          // Size
          _Label('SIZE'),
          const SizedBox(height: 10),
          _SegmentRow(
            options: const ['Small', 'Medium'],
            selected: config.size == WidgetSize.small ? 0 : 1,
            onTap: (i) => notifier.update(
              config.copyWith(
                size: i == 0 ? WidgetSize.small : WidgetSize.medium,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Style
          _Label('STYLE'),
          const SizedBox(height: 10),
          _StylePicker(
            selected: config.style.index,
            onTap: (i) =>
                notifier.update(config.copyWith(style: ClockStyle.values[i])),
          ),
          const SizedBox(height: 24),

          // Palette
          _Label('COLOR PALETTE'),
          const SizedBox(height: 10),
          _PalettePicker(
            selected: config.paletteIndex,
            onTap: (i) => notifier.update(config.copyWith(paletteIndex: i)),
          ),
          const SizedBox(height: 24),

          // Font
          _Label('FONT'),
          const SizedBox(height: 10),
          _FontPicker(
            selected: config.fontIndex,
            onTap: (i) => notifier.update(config.copyWith(fontIndex: i)),
          ),
          const SizedBox(height: 24),

          // Options
          _Label('OPTIONS'),
          const SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                _ToggleRow(
                  label: '24-Hour Format',
                  value: config.show24h,
                  onChanged: (v) =>
                      notifier.update(config.copyWith(show24h: v)),
                ),
                const Divider(height: 1, color: AppColors.border),
                _ToggleRow(
                  label: 'Show Date',
                  value: config.showDate,
                  onChanged: (v) =>
                      notifier.update(config.copyWith(showDate: v)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Save CTA
          FilledButton(
            onPressed: () {
              // Config already saved reactively; show platform instructions
              _showAddInstructions(context);
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.accent,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Save & Add to Home Screen',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  void _showAddInstructions(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const _AddToHomeSheet(),
    );
  }
}

// ---------------------------------------------------------------------------
// Sub-widgets
// ---------------------------------------------------------------------------

class _Section extends StatelessWidget {
  const _Section({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 20),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(16),
    ),
    child: child,
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      color: AppColors.textSecondary,
      fontSize: 12,
      fontWeight: FontWeight.w600,
      letterSpacing: 1,
    ),
  );
}

class _SegmentRow extends StatelessWidget {
  const _SegmentRow({
    required this.options,
    required this.selected,
    required this.onTap,
  });

  final List<String> options;
  final int selected;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (var i = 0; i < options.length; i++) ...[
        Expanded(
          child: GestureDetector(
            onTap: () => onTap(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: selected == i ? AppColors.accent : AppColors.card,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Text(
                options[i],
                style: TextStyle(
                  color: selected == i ? Colors.white : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
        if (i < options.length - 1) const SizedBox(width: 8),
      ],
    ],
  );
}

const _clockStyleLabels = ['Digital Minimal', 'Digital Bold', 'Analog Clean'];

class _StylePicker extends StatelessWidget {
  const _StylePicker({required this.selected, required this.onTap});
  final int selected;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (var i = 0; i < _clockStyleLabels.length; i++) ...[
        GestureDetector(
          onTap: () => onTap(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: selected == i
                  ? AppColors.accent.withAlpha(34)
                  : AppColors.card,
              border: Border.all(
                color: selected == i ? AppColors.accent : AppColors.border,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _clockStyleLabels[i],
                    style: TextStyle(
                      color: selected == i
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                      fontWeight: selected == i
                          ? FontWeight.w600
                          : FontWeight.w400,
                      fontSize: 14,
                    ),
                  ),
                ),
                if (selected == i)
                  const Icon(Icons.check, color: AppColors.accent, size: 18),
              ],
            ),
          ),
        ),
        if (i < _clockStyleLabels.length - 1) const SizedBox(height: 6),
      ],
    ],
  );
}

class _PalettePicker extends StatelessWidget {
  const _PalettePicker({required this.selected, required this.onTap});
  final int selected;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (var i = 0; i < kPalettes.length; i++)
        GestureDetector(
          onTap: () => onTap(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: kPalettes[i].bg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: selected == i
                    ? kPalettes[i].primary
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: kPalettes[i].primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  kPalettes[i].name,
                  style: TextStyle(
                    color: kPalettes[i].text.withAlpha(153),
                    fontSize: 7,
                  ),
                ),
              ],
            ),
          ),
        ),
    ],
  );
}

class _FontPicker extends StatelessWidget {
  const _FontPicker({required this.selected, required this.onTap});
  final int selected;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (var i = 0; i < kFonts.length; i++)
        GestureDetector(
          onTap: () => onTap(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: selected == i ? AppColors.accent : AppColors.card,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              kFonts[i],
              style: TextStyle(
                fontFamily: kFonts[i],
                color: selected == i ? Colors.white : AppColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
        ),
    ],
  );
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: AppColors.accent,
          activeTrackColor: AppColors.accent.withAlpha(153),
        ),
      ],
    ),
  );
}

class _AddToHomeSheet extends StatelessWidget {
  const _AddToHomeSheet();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Add Widget to Home Screen',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        const _Step(
          number: '1',
          text: 'Long-press an empty area on your home screen',
        ),
        const _Step(
          number: '2',
          text:
              'Tap the "+" button in the top-left corner (iOS) or "Widgets" (Android)',
        ),
        const _Step(
          number: '3',
          text: 'Search for "Widget Toolbox" and select the Clock widget',
        ),
        const _Step(
          number: '4',
          text: 'Choose your preferred size and tap "Add Widget"',
        ),
      ],
    ),
  );
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.text});
  final String number;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            color: AppColors.accent,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ),
      ],
    ),
  );
}
