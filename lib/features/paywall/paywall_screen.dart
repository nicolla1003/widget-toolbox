import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget_toolbox/core/theme/app_theme.dart';
import 'package:widget_toolbox/shared/providers/pro_provider.dart';

class PaywallScreen extends ConsumerWidget {
  const PaywallScreen({super.key});

  static const _features = [
    (
      icon: '🎨',
      title: '10 Premium Widgets',
      desc: 'Habits, Pomodoro, Photos & more',
    ),
    (
      icon: '🎛️',
      title: 'Full Customization',
      desc: 'Every color, font, and style unlocked',
    ),
    (
      icon: '🆕',
      title: 'Future Widgets Free',
      desc: 'Every new widget we add, included',
    ),
    (
      icon: '🚫',
      title: 'No Ads Ever',
      desc: 'Clean, distraction-free experience',
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(
      leading: IconButton(
        icon: const Icon(Icons.close),
        onPressed: () => Navigator.pop(context),
      ),
    ),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
      children: [
        const SizedBox(height: 8),
        const Center(child: Text('✨', style: TextStyle(fontSize: 56))),
        const SizedBox(height: 8),
        const Text(
          'Unlock Pro',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.w800,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        const Text(
          'One purchase. Lifetime access. No subscriptions ever.',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 28),

        for (final f in _features) ...[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Text(f.icon, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        f.title,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        f.desc,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
        ],

        const SizedBox(height: 18),
        FilledButton(
          onPressed: () async {
            // TODO: replace with real RevenueCat purchase
            await ref.read(proProvider.notifier).unlock();
            if (context.mounted) Navigator.pop(context);
          },
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.accent,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            shadowColor: AppColors.accent.withAlpha(102),
            elevation: 8,
          ),
          child: const Text(
            'Unlock Everything — \$4.99',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(height: 14),
        Center(
          child: GestureDetector(
            onTap: () => ref.read(proProvider.notifier).restore(),
            child: const Text(
              'Restore Purchase',
              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'One-time payment. No recurring charges. No auto-renewal.',
          style: TextStyle(
            color: AppColors.textMuted,
            fontSize: 10,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    ),
  );
}
