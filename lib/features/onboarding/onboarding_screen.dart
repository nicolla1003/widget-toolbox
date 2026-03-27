import 'package:flutter/material.dart';
import 'package:widget_toolbox/core/theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _page = 0;

  static const _pages = [
    _PageData(
      visual: '🎨',
      title: 'Beautiful Widgets',
      subtitle:
          'Transform your home screen with stunning, customizable widgets',
    ),
    _PageData(
      visual: '⚙️',
      title: 'Make It Yours',
      subtitle: 'Colors, fonts, sizes — every detail is in your control',
    ),
    _PageData(
      visual: '🔓',
      title: 'Unlock Everything',
      subtitle: '10 premium widgets. One purchase. No subscriptions.',
    ),
  ];

  void _finish() => Navigator.pushReplacementNamed(context, '/home');

  @override
  Widget build(BuildContext context) {
    final p = _pages[_page];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Text(p.visual, style: const TextStyle(fontSize: 80)),
              const SizedBox(height: 32),
              Text(
                p.title,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                p.subtitle,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const Spacer(),

              // Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pages.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: i == _page ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _page ? AppColors.accent : AppColors.border,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _page < 2
                      ? () => setState(() => _page++)
                      : _finish,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.accent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    _page < 2 ? 'Next' : 'Get Started',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              if (_page < 2) ...[
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: _finish,
                  child: const Text(
                    'Skip',
                    style: TextStyle(color: AppColors.textMuted, fontSize: 14),
                  ),
                ),
              ],
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _PageData {
  const _PageData({
    required this.visual,
    required this.title,
    required this.subtitle,
  });
  final String visual;
  final String title;
  final String subtitle;
}
