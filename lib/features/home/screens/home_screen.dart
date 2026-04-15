import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import '../../property/bloc/property_bloc.dart';
import '../../../models/property_model.dart';
import '../../../core/theme/app_theme.dart';
import '../widgets/property_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollCtrl = ScrollController();
  int _page = 1;

  @override
  void initState() {
    super.initState();
    context.read<PropertyBloc>().add(PropertyLoadEvent(refresh: true));
    _scrollCtrl.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollCtrl.position.pixels >= _scrollCtrl.position.maxScrollExtent - 200) {
      final state = context.read<PropertyBloc>().state;
      if (state is PropertyLoadedState && state.hasMore) {
        _page++;
        context.read<PropertyBloc>().add(PropertyLoadEvent(page: _page));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        controller: _scrollCtrl,
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ─── Custom Header ──────────────────────────────────────────────
          SliverAppBar(
            floating: true,
            pinned: false,
            backgroundColor: AppTheme.background,
            surfaceTintColor: Colors.transparent,
            leadingWidth: 70,
            leading: IconButton(
              icon: const Icon(Icons.menu_rounded, color: AppTheme.primary, size: 28),
              onPressed: () {},
            ),
            title: Text('NearPG',
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.primary,
                  letterSpacing: -0.5,
                )),
            actions: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppTheme.primary.withValues(alpha: 0.1),
                    child: ClipOval(
                      child: Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT6_L6c3_T9H4_7_7_7_T_T_T_T_T_T_T_T_T_T_T_T&s',
                        errorBuilder: (_, __, ___) => const Icon(Icons.person, color: AppTheme.primary),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: Stack(
                      children: [
                        const Icon(Icons.notifications_none_rounded, color: AppTheme.textDeep, size: 26),
                        Positioned(
                          top: 2, right: 2,
                          child: Container(
                            width: 8, height: 8,
                            decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                          ),
                        ),
                      ],
                    ),
                    onPressed: () => context.push('/notifications'),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ],
          ),

          // ─── Search Bar ─────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: GestureDetector(
                onTap: () => context.push('/search'),
                child: Container(
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 20),
                      const Icon(Icons.search_rounded, color: AppTheme.primary, size: 24),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text('Where are you going?', style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 16)),
                      ),
                      Container(
                        margin: const EdgeInsets.all(8),
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppTheme.primary,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Icon(Icons.tune_rounded, color: Colors.white, size: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ─── Gender Categories ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: _GenderCard(
                      label: 'Mens\nPG',
                      icon: Icons.man_rounded,
                      color: AppTheme.primary,
                      imagePath: 'assets/images/man_icon.png', // Ideally a stylized icon or background image
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _GenderCard(
                      label: 'Ladies\nPG',
                      icon: Icons.woman_rounded,
                      color: AppTheme.secondary,
                      imagePath: 'assets/images/woman_icon.png',
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ─── Top Recommendations Header ───────────────────────────────
          _buildSectionHeader('Top Recommendations', context),

          // ─── Top Recommendations Horizontal List ────────────────────
          SliverToBoxAdapter(
            child: SizedBox(
              height: 380,
              child: BlocBuilder<PropertyBloc, PropertyState>(
                builder: (context, state) {
                  List<PropertyModel> props = [];
                  if (state is PropertyLoadedState) {
                    props = state.properties;
                  }
                  if (props.isEmpty) return const SizedBox.shrink();

                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    separatorBuilder: (_, __) => const SizedBox(width: 16),
                    itemCount: props.length,
                    itemBuilder: (context, i) => _RecommendationCard(property: props[i]),
                  );
                },
              ),
            ),
          ),

          // ─── Nearby Places Header ─────────────────────────────────────
          _buildSectionHeader('Nearby Places', context, subtitle: 'WALKABLE DISTANCE'),

          // ─── Nearby Places Vertical List ─────────────────────────────
          BlocBuilder<PropertyBloc, PropertyState>(
            builder: (ctx, state) {
              if (state is PropertyLoadingState) {
                return SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (_, __) => _ShimmerCard(),
                      childCount: 3,
                    ),
                  ),
                );
              }

              List<PropertyModel> props = [];
              if (state is PropertyLoadedState) {
                props = state.properties;
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index == props.length) return const SizedBox(height: 100);
                      return PropertyCard(
                        property: props[index],
                        onTap: () => context.push('/property/${props[index].id}', extra: props[index]),
                      ).animate().fadeIn().slideY(begin: 0.1, end: 0);
                    },
                    childCount: props.length + 1,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, BuildContext context, {String? subtitle}) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (subtitle != null)
              Text(subtitle, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w800, color: AppTheme.primary, letterSpacing: 1.5)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: Theme.of(context).textTheme.headlineMedium),
                TextButton(
                  onPressed: () {},
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('See all', style: GoogleFonts.outfit(color: AppTheme.primary, fontWeight: FontWeight.w700)),
                      const Icon(Icons.chevron_right_rounded, size: 20, color: AppTheme.primary),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _GenderCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final String imagePath;

  const _GenderCard({required this.label, required this.icon, required this.color, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 5)),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 18),
              ),
              const Spacer(),
              Text(label, style: GoogleFonts.outfit(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800, height: 1.2)),
            ],
          ),
          Positioned(
            right: -10,
            bottom: -10,
            child: Opacity(
              opacity: 0.2,
              child: Icon(icon, color: Colors.white, size: 80),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecommendationCard extends StatelessWidget {
  final PropertyModel property;
  const _RecommendationCard({required this.property});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.network(
                  property.thumbnail,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              // Favorite button
              Positioned(
                top: 20, right: 20,
                child: Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.favorite_rounded, color: Colors.white, size: 24),
                ),
              ),
              // Rating and Price Overlay
              Positioned(
                bottom: 20, left: 20, right: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: AppTheme.accent, size: 18),
                        const SizedBox(width: 4),
                        Text(property.rating.toStringAsFixed(1), style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      property.name,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(property.address, style: GoogleFonts.outfit(color: Colors.white.withValues(alpha: 0.8), fontSize: 12, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text('₹${property.pricePerNight.toInt().toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}', 
                             style: GoogleFonts.outfit(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
                        Text('/mo', style: GoogleFonts.outfit(color: Colors.white.withValues(alpha: 0.7), fontSize: 14)),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                          child: Text('NEW ARRIVAL', style: GoogleFonts.outfit(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w800)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ShimmerCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[200]!,
      highlightColor: Colors.grey[50]!,
      child: Container(
        height: 240,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}
