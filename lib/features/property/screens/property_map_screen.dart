import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../models/property_model.dart';
import '../bloc/property_bloc.dart';

class PropertyMapScreen extends StatefulWidget {
  const PropertyMapScreen({super.key});

  @override
  State<PropertyMapScreen> createState() => _PropertyMapScreenState();
}

class _PropertyMapScreenState extends State<PropertyMapScreen> {
  static const List<String> _filters = [
    'Mens PG',
    'Ladies PG',
    'Co-Living',
    'AC Rooms',
  ];

  static const List<Alignment> _markerSlots = [
    Alignment(-0.42, -0.26),
    Alignment(0.42, 0.04),
    Alignment(0.1, 0.32),
    Alignment(-0.18, 0.02),
  ];

  static final List<PropertyModel> _fallbackProperties = [
    PropertyModel(
      id: 'preview-1',
      ownerId: 'preview',
      name: 'Elite Urban Suites',
      description: 'A refined city stay with premium finishes and flexible sharing options.',
      pricePerNight: 15000,
      address: 'Koramangala, Bangalore',
      amenities: ['WiFi', 'Meals', 'Laundry'],
      maxGuests: 2,
      bedrooms: 1,
      bathrooms: 1,
      isPublished: true,
      images: [
        'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=900',
      ],
      ownerName: 'NearPG Host',
      rating: 4.9,
      reviewCount: 124,
      distance: 1.2,
      createdAt: DateTime(2026, 1, 1),
    ),
    PropertyModel(
      id: 'preview-2',
      ownerId: 'preview',
      name: 'Ruby Residency',
      description: 'Compact premium rooms with strong connectivity and daily essentials.',
      pricePerNight: 12000,
      address: 'HSR Layout, Bangalore',
      amenities: ['WiFi', 'Workspace', 'Housekeeping'],
      maxGuests: 2,
      bedrooms: 1,
      bathrooms: 1,
      isPublished: true,
      images: [
        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=900',
      ],
      ownerName: 'NearPG Host',
      rating: 4.7,
      reviewCount: 89,
      distance: 2.0,
      createdAt: DateTime(2026, 1, 2),
    ),
    PropertyModel(
      id: 'preview-3',
      ownerId: 'preview',
      name: 'Crimson Co-Living',
      description: 'Community-driven stay with lounge access and thoughtful common areas.',
      pricePerNight: 18000,
      address: 'Indiranagar, Bangalore',
      amenities: ['Lounge', 'Meals', 'Gym'],
      maxGuests: 3,
      bedrooms: 2,
      bathrooms: 2,
      isPublished: true,
      images: [
        'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=900',
      ],
      ownerName: 'NearPG Host',
      rating: 4.8,
      reviewCount: 102,
      distance: 1.7,
      createdAt: DateTime(2026, 1, 3),
    ),
    PropertyModel(
      id: 'preview-4',
      ownerId: 'preview',
      name: 'The Oak Address',
      description: 'Quiet premium rooms with easy access to the city core.',
      pricePerNight: 13500,
      address: 'Jayanagar, Bangalore',
      amenities: ['Power Backup', 'Laundry', 'WiFi'],
      maxGuests: 2,
      bedrooms: 1,
      bathrooms: 1,
      isPublished: true,
      images: [
        'https://images.unsplash.com/photo-1484154218962-a197022b5858?w=900',
      ],
      ownerName: 'NearPG Host',
      rating: 4.6,
      reviewCount: 71,
      distance: 2.4,
      createdAt: DateTime(2026, 1, 4),
    ),
  ];

  int _selectedFilter = 0;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    final state = context.read<PropertyBloc>().state;
    if (state is! PropertyLoadedState &&
        state is! PropertyLoadingState &&
        state is! PropertyLoadingMoreState) {
      context.read<PropertyBloc>().add(PropertyLoadEvent(refresh: true));
    }
  }

  List<PropertyModel> _propertiesFor(PropertyState state) {
    if (state is PropertyLoadedState && state.properties.isNotEmpty) {
      return state.properties.take(4).toList();
    }
    if (state is PropertyLoadingMoreState && state.current.isNotEmpty) {
      return state.current.take(4).toList();
    }
    return _fallbackProperties;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: BlocBuilder<PropertyBloc, PropertyState>(
        builder: (context, state) {
          final properties = _propertiesFor(state);
          final clampedIndex = _selectedIndex.clamp(0, properties.length - 1);
          final selectedProperty = properties[clampedIndex];

          return Stack(
            children: [
              const Positioned.fill(child: _MapBackdrop()),
              SafeArea(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
                      child: _SearchHeader(
                        onTapSearch: () => context.push('/search'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 52,
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        scrollDirection: Axis.horizontal,
                        itemCount: _filters.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 12),
                        itemBuilder: (context, index) => _FilterCapsule(
                          label: _filters[index],
                          selected: index == _selectedFilter,
                          onTap: () => setState(() => _selectedFilter = index),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: const Alignment(-0.05, 0.18),
                child: IgnorePointer(
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryLight,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primary.withValues(alpha: 0.22),
                          blurRadius: 22,
                          spreadRadius: 8,
                        ),
                      ],
                      border: Border.all(color: Colors.white, width: 3),
                    ),
                  ),
                ),
              ),
              ...List.generate(
                properties.length,
                (index) => Align(
                  alignment: _markerSlots[index % _markerSlots.length],
                  child: _PriceMarker(
                    label: _shortPrice(properties[index].pricePerNight),
                    selected: index == clampedIndex,
                    onTap: () => setState(() => _selectedIndex = index),
                  ),
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: 122,
                child: _PropertyPreviewCard(
                  property: selectedProperty,
                  onViewDetails: () => context.push(
                    '/property/${selectedProperty.id}',
                    extra: selectedProperty,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  static String _shortPrice(double value) {
    final compact = value / 1000;
    final decimals = compact.truncateToDouble() == compact ? 0 : 1;
    return 'Rs ${compact.toStringAsFixed(decimals)}K';
  }
}

class _SearchHeader extends StatelessWidget {
  final VoidCallback onTapSearch;

  const _SearchHeader({required this.onTapSearch});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapSearch,
      child: Container(
        height: 92,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.white.withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: AppTheme.border.withValues(alpha: 0.9)),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryDark.withValues(alpha: 0.07),
              blurRadius: 28,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppTheme.surfaceMd,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.search_rounded,
                color: AppTheme.primary,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'NearPG',
                    style: GoogleFonts.outfit(
                      color: AppTheme.primary,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Search premium stays around you',
                    style: GoogleFonts.outfit(
                      color: AppTheme.textMuted,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGrad,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primary.withValues(alpha: 0.22),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: const Icon(
                Icons.tune_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterCapsule extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterCapsule({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        decoration: BoxDecoration(
          gradient: selected ? AppTheme.primaryGrad : null,
          color: selected ? null : AppTheme.white.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected
                ? AppTheme.primaryLight.withValues(alpha: 0.5)
                : AppTheme.border.withValues(alpha: 0.9),
          ),
          boxShadow: [
            BoxShadow(
              color: selected
                  ? AppTheme.primary.withValues(alpha: 0.22)
                  : Colors.black.withValues(alpha: 0.04),
              blurRadius: selected ? 18 : 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: selected ? Colors.white : AppTheme.textBody,
            fontSize: 15,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _PriceMarker extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PriceMarker({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              gradient: selected ? AppTheme.primaryGrad : null,
              color: selected ? null : AppTheme.white.withValues(alpha: 0.96),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: selected ? Colors.white : AppTheme.border,
                width: selected ? 2.4 : 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: selected
                      ? AppTheme.primary.withValues(alpha: 0.22)
                      : Colors.black.withValues(alpha: 0.06),
                  blurRadius: selected ? 18 : 12,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Text(
              label,
              style: GoogleFonts.outfit(
                color: selected ? Colors.white : AppTheme.primary,
                fontSize: 15,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Container(
            width: 3,
            height: 18,
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              color: selected ? AppTheme.primary : AppTheme.primary.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ],
      ),
    );
  }
}

class _PropertyPreviewCard extends StatelessWidget {
  final PropertyModel property;
  final VoidCallback onViewDetails;

  const _PropertyPreviewCard({
    required this.property,
    required this.onViewDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white.withValues(alpha: 0.97),
        borderRadius: BorderRadius.circular(36),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.9)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryDark.withValues(alpha: 0.1),
            blurRadius: 30,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.network(
              property.thumbnail,
              width: 126,
              height: 126,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        property.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          color: AppTheme.textDeep,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          height: 1.0,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF3E4),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded, color: AppTheme.accent, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            property.rating.toStringAsFixed(1),
                            style: GoogleFonts.outfit(
                              color: AppTheme.accent,
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.location_on_rounded, color: AppTheme.textMuted, size: 16),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        '${property.distance?.toStringAsFixed(1) ?? '1.2'} km away',
                        style: GoogleFonts.outfit(
                          color: AppTheme.textMuted,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Rs ${property.pricePerNight.toInt()}',
                              style: GoogleFonts.outfit(
                                color: AppTheme.primary,
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            TextSpan(
                              text: ' / mo',
                              style: GoogleFonts.outfit(
                                color: AppTheme.textMuted,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 150,
                      child: GradientButton(
                        text: 'View Details',
                        icon: Icons.arrow_outward_rounded,
                        height: 56,
                        expand: true,
                        fontSize: 15,
                        onPressed: onViewDetails,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MapBackdrop extends StatelessWidget {
  const _MapBackdrop();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFFE2C5BF),
                Color(0xFFF5EFEC),
                Color(0xFFD7B4AE),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        Positioned(
          top: -50,
          right: -30,
          child: _SoftGlow(
            color: AppTheme.primaryLight.withValues(alpha: 0.22),
            size: 190,
          ),
        ),
        Positioned(
          bottom: 120,
          left: -70,
          child: _SoftGlow(
            color: Colors.white.withValues(alpha: 0.45),
            size: 220,
          ),
        ),
        const Positioned.fill(
          child: CustomPaint(
            painter: _MapGridPainter(),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withValues(alpha: 0.1),
                  Colors.transparent,
                  Colors.white.withValues(alpha: 0.08),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SoftGlow extends StatelessWidget {
  final Color color;
  final double size;

  const _SoftGlow({
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: 80,
            spreadRadius: 30,
          ),
        ],
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  const _MapGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final thinPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.14)
      ..strokeWidth = 1;

    final strongPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.22)
      ..strokeWidth = 2;

    for (double x = 0; x <= size.width; x += 18) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), thinPaint);
    }
    for (double y = 0; y <= size.height; y += 18) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), thinPaint);
    }
    for (double x = 0; x <= size.width; x += 72) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), strongPaint);
    }
    for (double y = 0; y <= size.height; y += 72) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), strongPaint);
    }

    final arterialPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.38)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final branchPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.26)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final pathA = Path()
      ..moveTo(size.width * 0.12, 0)
      ..cubicTo(
        size.width * 0.02,
        size.height * 0.2,
        size.width * 0.06,
        size.height * 0.6,
        size.width * 0.14,
        size.height,
      );
    canvas.drawPath(pathA, arterialPaint);

    final pathB = Path()
      ..moveTo(size.width * 0.88, size.height * 0.08)
      ..cubicTo(
        size.width * 0.74,
        size.height * 0.2,
        size.width * 0.7,
        size.height * 0.52,
        size.width * 0.56,
        size.height * 0.82,
      );
    canvas.drawPath(pathB, branchPaint);

    final pathC = Path()
      ..moveTo(size.width * 0.22, size.height * 0.28)
      ..quadraticBezierTo(
        size.width * 0.52,
        size.height * 0.18,
        size.width * 0.9,
        size.height * 0.3,
      );
    canvas.drawPath(pathC, branchPaint);

    final pathD = Path()
      ..moveTo(size.width * 0.28, size.height * 0.78)
      ..quadraticBezierTo(
        size.width * 0.44,
        size.height * 0.66,
        size.width * 0.62,
        size.height * 0.74,
      );
    canvas.drawPath(pathD, branchPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
