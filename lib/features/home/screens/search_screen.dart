import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/theme/app_theme.dart';
import '../../../models/property_model.dart';
import '../../property/bloc/property_bloc.dart';
import '../../home/widgets/property_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchCtrl = TextEditingController();
  double? _minPrice;
  double? _maxPrice;
  int? _guests;
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    context.read<PropertyBloc>().add(PropertyLoadEvent(refresh: true));
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _search() {
    context.read<PropertyBloc>().add(
      PropertyLoadEvent(
        search: _searchCtrl.text.trim().isEmpty ? null : _searchCtrl.text.trim(),
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        guests: _guests,
        refresh: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textDeep),
          onPressed: () => context.go('/home'),
        ),
        title: Text(
          'Find Your PG',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, color: AppTheme.textDeep),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _showFilters ? Icons.filter_list_off_rounded : Icons.tune_rounded,
              color: _showFilters ? AppTheme.primary : AppTheme.textDeep,
            ),
            onPressed: () => setState(() => _showFilters = !_showFilters),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Container(
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchCtrl,
                style: GoogleFonts.outfit(
                  color: AppTheme.textDeep,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: 'Search city, area or PG name...',
                  hintStyle: GoogleFonts.outfit(
                    color: AppTheme.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                  prefixIcon: const Icon(Icons.search_rounded, color: AppTheme.primary, size: 24),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.send_rounded, color: AppTheme.primary, size: 20),
                    onPressed: _search,
                  ),
                ),
                onSubmitted: (_) => _search(),
              ),
            ),
          ).animate().fadeIn(),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.fastOutSlowIn,
            child: _showFilters
                ? _FilterPanel(
                    minPrice: _minPrice,
                    maxPrice: _maxPrice,
                    guests: _guests,
                    onChanged: (min, max, guests) => setState(() {
                      _minPrice = min;
                      _maxPrice = max;
                      _guests = guests;
                    }),
                    onApply: () {
                      _search();
                      setState(() => _showFilters = false);
                    },
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: BlocBuilder<PropertyBloc, PropertyState>(
              builder: (context, state) {
                if (state is PropertyLoadingState) {
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemCount: 3,
                    itemBuilder: (_, __) => const _SearchShimmer(),
                  );
                }

                List<PropertyModel> properties = [];
                if (state is PropertyLoadedState) {
                  properties = state.properties;
                }
                if (state is PropertyLoadingMoreState) {
                  properties = state.current;
                }

                if (properties.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withValues(alpha: 0.05),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.search_off_rounded,
                            size: 64,
                            color: AppTheme.primary,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'No results found',
                          style: GoogleFonts.outfit(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textDeep,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try different keywords or filters',
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            color: AppTheme.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn();
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  physics: const BouncingScrollPhysics(),
                  itemCount: properties.length,
                  itemBuilder: (context, index) => PropertyCard(
                    property: properties[index],
                    onTap: () => context.push(
                      '/property/${properties[index].id}',
                      extra: properties[index],
                    ),
                  ).animate(delay: (index * 50).ms).fadeIn().slideY(begin: 0.05, end: 0),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterPanel extends StatefulWidget {
  final double? minPrice;
  final double? maxPrice;
  final int? guests;
  final void Function(double?, double?, int?) onChanged;
  final VoidCallback onApply;

  const _FilterPanel({
    required this.minPrice,
    required this.maxPrice,
    required this.guests,
    required this.onChanged,
    required this.onApply,
  });

  @override
  State<_FilterPanel> createState() => _FilterPanelState();
}

class _FilterPanelState extends State<_FilterPanel> {
  RangeValues _priceRange = const RangeValues(2000, 20000);
  int _guests = 1;

  @override
  void initState() {
    super.initState();
    if (widget.minPrice != null || widget.maxPrice != null) {
      _priceRange = RangeValues(
        widget.minPrice ?? 2000,
        widget.maxPrice ?? 20000,
      );
    }
    _guests = widget.guests ?? 1;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Monthly Rent',
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.textDeep,
                ),
              ),
              Text(
                'Rs ${_priceRange.start.toInt()} - Rs ${_priceRange.end.toInt()}',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          RangeSlider(
            values: _priceRange,
            min: 2000,
            max: 40000,
            activeColor: AppTheme.primary,
            inactiveColor: AppTheme.border,
            onChanged: (values) => setState(() => _priceRange = values),
          ),
          const SizedBox(height: 16),
          Text(
            'Room Sharing',
            style: GoogleFonts.outfit(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppTheme.textDeep,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [1, 2, 3, 4]
                .map(
                  (guestCount) => GestureDetector(
                    onTap: () => setState(() => _guests = guestCount),
                    child: Container(
                      width: 44,
                      height: 44,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: _guests == guestCount ? AppTheme.primary : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _guests == guestCount ? AppTheme.primary : AppTheme.border,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '$guestCount',
                          style: GoogleFonts.outfit(
                            color: _guests == guestCount ? Colors.white : AppTheme.textDeep,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                widget.onChanged(_priceRange.start, _priceRange.end, _guests);
                widget.onApply();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                'Apply Filters',
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchShimmer extends StatelessWidget {
  const _SearchShimmer();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[100]!,
      highlightColor: Colors.white,
      child: Container(
        height: 240,
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}
