import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../property/bloc/property_bloc.dart';
import '../../../models/property_model.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/gradient_button.dart';

class PropertyDetailScreen extends StatefulWidget {
  final String propertyId;
  final PropertyModel? property;
  const PropertyDetailScreen({super.key, required this.propertyId, this.property});
  @override
  State<PropertyDetailScreen> createState() => _PropertyDetailScreenState();
}

class _PropertyDetailScreenState extends State<PropertyDetailScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PropertyBloc>().add(PropertyLoadDetailEvent(widget.propertyId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PropertyBloc, PropertyState>(
      builder: (ctx, state) {
        PropertyModel? p;
        if (state is PropertyDetailLoadedState) p = state.property;
        if (p == null && widget.property != null) p = widget.property;

        if (p == null && state is PropertyLoadingState) {
          return const Scaffold(
            backgroundColor: AppTheme.background,
            body: Center(child: CircularProgressIndicator(color: AppTheme.primary)),
          );
        }
        if (p == null) {
          return Scaffold(
            backgroundColor: AppTheme.background,
            body: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Text('🏠', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 12),
              Text('Property not found', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Go Home')),
            ])),
          );
        }

        return Scaffold(
          backgroundColor: AppTheme.background,
          body: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ─── Modern Image Gallery Header ──────────────────────────
              SliverAppBar(
                expandedHeight: 400,
                pinned: true,
                backgroundColor: AppTheme.background,
                surfaceTintColor: Colors.transparent,
                leadingWidth: 70,
                leading: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                      child: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textDeep, size: 18),
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Row(
                      children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                          child: const Icon(Icons.favorite_border_rounded, color: AppTheme.primary, size: 22),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                          child: const Icon(Icons.share_outlined, color: AppTheme.textDeep, size: 22),
                        ),
                      ],
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    children: [
                      p.images.isEmpty
                          ? CachedNetworkImage(imageUrl: p.thumbnail, fit: BoxFit.cover, width: double.infinity, height: double.infinity)
                          : PageView.builder(
                              itemCount: p.images.length,
                              itemBuilder: (_, i) => CachedNetworkImage(imageUrl: p!.images[i], fit: BoxFit.cover, width: double.infinity, height: double.infinity),
                            ),
                      Positioned(
                        bottom: 30, right: 16,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(12)),
                          child: Text('1 / ${p.images.length.clamp(1, 99)}', style: GoogleFonts.outfit(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ─── Property Content ───────────────────────────────────────
              SliverToBoxAdapter(
                child: Container(
                  transform: Matrix4.translationValues(0, -25, 0),
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Basic Info
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.name, style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.w900, color: AppTheme.textDeep, height: 1.1)),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on_rounded, color: AppTheme.primary, size: 16),
                                    const SizedBox(width: 4),
                                    Expanded(child: Text(p.address, style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 14, fontWeight: FontWeight.w500))),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(color: AppTheme.primary.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              children: [
                                const Icon(Icons.star_rounded, color: AppTheme.primary, size: 18),
                                const SizedBox(width: 4),
                                Text(p.rating.toStringAsFixed(1), style: GoogleFonts.outfit(color: AppTheme.primary, fontWeight: FontWeight.w800, fontSize: 14)),
                              ],
                            ),
                          ),
                        ],
                      ).animate().fadeIn().slideY(begin: 0.1, end: 0),

                      const SizedBox(height: 32),

                      // Quick Highlights / Stats
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _DetailStat(icon: Icons.bed_rounded, value: '${p.bedrooms}', label: 'BEDS'),
                          _DetailStat(icon: Icons.bathtub_rounded, value: '${p.bathrooms}', label: 'BATHS'),
                          _DetailStat(icon: Icons.square_foot_rounded, value: '250', label: 'SQFT'),
                        ],
                      ).animate(delay: 100.ms).fadeIn().scaleXY(begin: 0.9, end: 1),

                      const SizedBox(height: 32),

                      // Description
                      Text('Property Description', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
                      const SizedBox(height: 12),
                      Text(p.description, style: GoogleFonts.outfit(color: AppTheme.textBody, fontSize: 15, height: 1.6, fontWeight: FontWeight.w400)),
                      
                      const SizedBox(height: 32),

                      // Amenities Grid
                      Text('Amenities', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12, runSpacing: 12,
                        children: p.amenities.map((a) => _ModernAmenityChip(label: a)).toList(),
                      ),

                      const SizedBox(height: 32),

                      // Owner / Caretaker Info
                      Text('Hosted by', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))],
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: AppTheme.primary.withValues(alpha: 0.1),
                              child: Text(p.ownerName?[0] ?? 'O', style: GoogleFonts.outfit(color: AppTheme.primary, fontWeight: FontWeight.w900)),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p.ownerName ?? 'Property Owner', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w800, color: AppTheme.textDeep)),
                                  Text('Fast Responder', style: GoogleFonts.outfit(fontSize: 12, color: AppTheme.primary, fontWeight: FontWeight.w700)),
                                ],
                              ),
                            ),
                            Container(
                              width: 48, height: 48,
                              decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(16)),
                              child: const Icon(Icons.chat_bubble_rounded, color: Colors.white, size: 20),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          // ─── Floating Dynamic Bottom Bar ───────────────────────────
          bottomNavigationBar: Container(
            height: 100,
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 30),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, -5))],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Total Price', style: GoogleFonts.outfit(color: AppTheme.textMuted, fontSize: 13, fontWeight: FontWeight.w600)),
                    Row(
                      children: [
                        Text('₹${p.pricePerNight.toInt()}', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w900, color: AppTheme.primary)),
                        Text(' / mo', style: GoogleFonts.outfit(fontSize: 14, color: AppTheme.textMuted, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () => context.push('/booking', extra: p),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    minimumSize: const Size(160, 56),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    elevation: 5,
                    shadowColor: AppTheme.primary.withValues(alpha: 0.4),
                  ),
                  child: Text('Book Now', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w900)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DetailStat extends StatelessWidget {
  final IconData icon;
  final String value, label;
  const _DetailStat({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppTheme.primary, size: 24),
          const SizedBox(height: 8),
          Text(value, style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w900, color: AppTheme.textDeep)),
          Text(label, style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w700, color: AppTheme.textMuted, letterSpacing: 0.5)),
        ],
      ),
    );
  }
}

class _ModernAmenityChip extends StatelessWidget {
  final String label;
  const _ModernAmenityChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.border.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle_rounded, color: AppTheme.primary, size: 14),
          const SizedBox(width: 8),
          Text(label, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600, color: AppTheme.textDeep)),
        ],
      ),
    );
  }
}
