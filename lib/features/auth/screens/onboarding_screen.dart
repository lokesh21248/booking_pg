import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/theme/app_theme.dart';

class _OnboardPage {
  final String emoji, title, subtitle;
  final Color accent;
  const _OnboardPage({required this.emoji, required this.title, required this.subtitle, required this.accent});
}

const _pages = [
  _OnboardPage(
    emoji: '🏠',
    title: 'Find Your Perfect PG',
    subtitle: 'Browse thousands of verified PG accommodations near colleges, offices, and metro stations.',
    accent: AppTheme.primary,
  ),
  _OnboardPage(
    emoji: '📅',
    title: 'Book in Seconds',
    subtitle: 'Choose your dates, pay securely with Razorpay, and get instant booking confirmation.',
    accent: AppTheme.secondary,
  ),
  _OnboardPage(
    emoji: '⭐',
    title: 'Trusted & Verified',
    subtitle: 'Every listing is owner-verified. Read real reviews from real tenants before you book.',
    accent: AppTheme.accent,
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _ctrl = PageController();
  int _page = 0;

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  void _next() {
    if (_page < _pages.length - 1) {
      _ctrl.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    } else {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Skip
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: () => context.go('/login'),
                child: const Text('Skip', style: TextStyle(color: AppTheme.textMuted)),
              ),
            ).animate().fadeIn(duration: 400.ms),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: _ctrl,
                onPageChanged: (i) => setState(() => _page = i),
                itemCount: _pages.length,
                itemBuilder: (_, i) => _OnboardPageWidget(page: _pages[i], size: size),
              ),
            ),

            // Dot indicator
            SmoothPageIndicator(
              controller: _ctrl,
              count: _pages.length,
              effect: ExpandingDotsEffect(
                dotColor: AppTheme.border,
                activeDotColor: _pages[_page].accent,
                dotHeight: 8, dotWidth: 8, expansionFactor: 3,
              ),
            ),
            const SizedBox(height: 32),

            // CTA Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(backgroundColor: _pages[_page].accent),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_page == _pages.length - 1 ? 'Get Started' : 'Next'),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward_rounded, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Already have account
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account? ', style: Theme.of(context).textTheme.bodySmall),
                GestureDetector(
                  onTap: () => context.go('/login'),
                  child: const Text('Sign In', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600, fontSize: 13)),
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _OnboardPageWidget extends StatelessWidget {
  final _OnboardPage page;
  final Size size;
  const _OnboardPageWidget({required this.page, required this.size});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Emoji in glowing circle
          Container(
            width: 140, height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: page.accent.withValues(alpha: 0.1),
              border: Border.all(color: page.accent.withValues(alpha: 0.3), width: 2),
              boxShadow: [BoxShadow(color: page.accent.withValues(alpha: 0.2), blurRadius: 40, spreadRadius: 5)],
            ),
            child: Center(child: Text(page.emoji, style: const TextStyle(fontSize: 64))),
          )
              .animate(key: ValueKey(page.title))
              .scaleXY(begin: 0.7, end: 1.0, duration: 500.ms, curve: Curves.elasticOut)
              .fadeIn(duration: 300.ms),

          const SizedBox(height: 40),
          Text(
            page.title,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w800),
            textAlign: TextAlign.center,
          )
              .animate(key: ValueKey('t${page.title}'))
              .slideY(begin: 0.2, end: 0, duration: 400.ms, delay: 100.ms)
              .fadeIn(duration: 400.ms),

          const SizedBox(height: 16),
          Text(
            page.subtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
            textAlign: TextAlign.center,
          )
              .animate(key: ValueKey('s${page.title}'))
              .slideY(begin: 0.2, end: 0, duration: 400.ms, delay: 200.ms)
              .fadeIn(duration: 400.ms),
        ],
      ),
    );
  }
}
