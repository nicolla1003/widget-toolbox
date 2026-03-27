import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget_toolbox/core/theme/app_theme.dart';
import 'package:widget_toolbox/features/home/widget_card.dart';
import 'package:widget_toolbox/shared/models/widget_info.dart';
import 'package:widget_toolbox/shared/providers/pro_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final isPro = ref.watch(proProvider);
    final filtered = switch (_filter) {
      'free' => kWidgets.where((w) => !w.isPremium).toList(),
      'pro' => kWidgets.where((w) => w.isPremium).toList(),
      _ => kWidgets,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Toolbox'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.pushNamed(context, '/settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Pro banner
          if (!isPro)
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/paywall'),
              child: Container(
                margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0x226C5CE7), Color(0x22FFD93D)],
                  ),
                  border: Border.all(color: AppColors.accent.withAlpha(68)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Unlock All Widgets',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            '10 widgets · Lifetime access',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        '\$4.99',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Filter chips
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                for (final f in ['all', 'free', 'pro'])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => setState(() => _filter = f),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _filter == f
                              ? AppColors.accent
                              : AppColors.card,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          f[0].toUpperCase() + f.substring(1),
                          style: TextStyle(
                            color: _filter == f
                                ? Colors.white
                                : AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1,
              ),
              itemCount: filtered.length,
              itemBuilder: (context, i) => WidgetCard(
                info: filtered[i],
                isPro: isPro,
                onTap: () {
                  if (filtered[i].isPremium && !isPro) {
                    Navigator.pushNamed(context, '/paywall');
                    return;
                  }
                  Navigator.pushNamed(
                    context,
                    '/widget/preview',
                    arguments: filtered[i],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
