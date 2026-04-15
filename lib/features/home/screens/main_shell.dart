import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_theme.dart';

class MainShell extends StatelessWidget {
  final Widget child;
  final String location;

  const MainShell({
    super.key,
    required this.child,
    required this.location,
  });

  int get _currentIndex {
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/saved')) return 1;
    if (location.startsWith('/bookings')) return 2;
    if (location.startsWith('/maps')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }

  void _onTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/saved');
        break;
      case 2:
        context.go('/bookings');
        break;
      case 3:
        context.go('/maps');
        break;
      case 4:
        context.go('/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = _currentIndex;

    return Scaffold(
      body: child,
      extendBody: true,
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: 96,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: AppTheme.white.withValues(alpha: 0.96),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: AppTheme.border.withValues(alpha: 0.8)),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryDark.withValues(alpha: 0.08),
                blurRadius: 28,
                offset: const Offset(0, 14),
              ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.explore_rounded,
                label: 'Explore',
                index: 0,
                current: current,
                onTap: (value) => _onTap(context, value),
              ),
              _NavItem(
                icon: Icons.favorite_rounded,
                label: 'Saved',
                index: 1,
                current: current,
                onTap: (value) => _onTap(context, value),
              ),
              _NavItem(
                icon: Icons.confirmation_number_rounded,
                label: 'Bookings',
                index: 2,
                current: current,
                onTap: (value) => _onTap(context, value),
              ),
              _NavItem(
                icon: Icons.map_rounded,
                label: 'Maps',
                index: 3,
                current: current,
                onTap: (value) => _onTap(context, value),
                emphasize: true,
              ),
              _NavItem(
                icon: Icons.person_rounded,
                label: 'Profile',
                index: 4,
                current: current,
                onTap: (value) => _onTap(context, value),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int current;
  final bool emphasize;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.current,
    required this.onTap,
    this.emphasize = false,
  });

  @override
  Widget build(BuildContext context) {
    final selected = index == current;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: selected ? 16 : 10,
          vertical: selected ? 12 : 8,
        ),
        decoration: selected
            ? BoxDecoration(
                gradient: emphasize ? AppTheme.heroGrad : AppTheme.primaryGrad,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.24),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              )
            : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: selected ? Colors.white : AppTheme.textMuted,
              size: emphasize && selected ? 24 : 22,
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: GoogleFonts.outfit(
                color: selected ? Colors.white : AppTheme.textMuted,
                fontSize: selected ? 11 : 10.5,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
