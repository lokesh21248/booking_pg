import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/design_system/design_system.dart';

class SearchScreenPremium extends StatefulWidget {
  const SearchScreenPremium({Key? key}) : super(key: key);

  @override
  State<SearchScreenPremium> createState() => _SearchScreenPremiumState();
}

class _SearchScreenPremiumState extends State<SearchScreenPremium> {
  final TextEditingController _searchController = TextEditingController();
  RangeValues _priceRange = const RangeValues(50, 500);
  double _selectedRating = 0;
  String _selectedLocation = 'All Locations';

  final List<Map<String, dynamic>> properties = [
    {
      'id': 1,
      'title': 'Luxury Modern Villa',
      'location': 'Bali, Indonesia',
      'rating': 4.9,
      'reviewCount': 128,
      'price': 250.0,
      'image':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400&h=300&fit=crop',
    },
    {
      'id': 2,
      'title': 'Cozy Downtown Apartment',
      'location': 'New York, USA',
      'rating': 4.7,
      'reviewCount': 256,
      'price': 180.0,
      'image':
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=400&h=300&fit=crop',
    },
    {
      'id': 3,
      'title': 'Beachfront Resort',
      'location': 'Maldives',
      'rating': 4.8,
      'reviewCount': 342,
      'price': 320.0,
      'image':
          'https://images.unsplash.com/photo-1570129477492-45ac003001a5?w=400&h=300&fit=crop',
    },
    {
      'id': 4,
      'title': 'Mountain Cabin',
      'location': 'Colorado, USA',
      'rating': 4.6,
      'reviewCount': 89,
      'price': 150.0,
      'image':
          'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?w=400&h=300&fit=crop',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Search Properties',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        elevation: 0,
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.md),
              color: AppColors.white,
              boxShadow: AppShadows.soft,
            ),
            child: const Icon(
              Icons.arrow_back_ios_rounded,
              color: AppColors.textPrimary,
              size: 20,
            ),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // Search Bar
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: PremiumSearchBar(
                hintText: 'Search by location or property...',
                controller: _searchController,
                onFilterTap: () {
                  _showAdvancedFilters();
                },
              ),
            ),
          ),

          // Filter Pills
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    PremiumBadge(
                      label: 'Price',
                      icon: Icons.price_change_outlined,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    PremiumBadge(
                      label: 'Rating 4.5+',
                      icon: Icons.star_outlined,
                      backgroundColor: AppColors.surfaceMuted,
                      textColor: AppColors.textSecondary,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    PremiumBadge(
                      label: 'WiFi',
                      icon: Icons.wifi_outlined,
                      backgroundColor: AppColors.surfaceMuted,
                      textColor: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Results Count
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.lg,
            ),
            sliver: SliverToBoxAdapter(
              child: Text(
                '${properties.length} Properties Found',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),

          // Properties List
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final property = properties[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                    child: PropertyCardHorizontal(
                      imageUrl: property['image'],
                      title: property['title'],
                      location: property['location'],
                      rating: property['rating'],
                      price: property['price'],
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/property-detail',
                        );
                      },
                    ),
                  );
                },
                childCount: properties.length,
              ),
            ),
          ),

          // Bottom Spacing
          SliverPadding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xl),
            sliver: SliverToBoxAdapter(
              child: Container(),
            ),
          ),
        ],
      ),
    );
  }

  void _showAdvancedFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.8,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(AppRadius.lg),
                topRight: Radius.circular(AppRadius.lg),
              ),
            ),
            child: ListView(
              controller: scrollController,
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                // Drag Handle
                Center(
                  child: Container(
                    height: 4,
                    width: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: AppColors.gray300,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Price Range
                Text(
                  'Price Range',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${_priceRange.start.toStringAsFixed(0)}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      '\$${_priceRange.end.toStringAsFixed(0)}',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                RangeSlider(
                  values: _priceRange,
                  min: 0,
                  max: 1000,
                  activeColor: AppColors.primary,
                  inactiveColor: AppColors.gray300,
                  onChanged: (RangeValues values) {
                    setState(() {
                      _priceRange = values;
                    });
                  },
                ),
                const SizedBox(height: AppSpacing.lg),

                // Rating Filter
                Text(
                  'Minimum Rating',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                RatingBar(
                  initialRating: _selectedRating,
                  onRatingChanged: (rating) {
                    setState(() {
                      _selectedRating = rating;
                    });
                  },
                ),
                const SizedBox(height: AppSpacing.lg),

                // Location Filter
                Text(
                  'Location',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Column(
                  children: [
                    'All Locations',
                    'Bali',
                    'New York',
                    'Maldives',
                    'Tokyo',
                  ]
                      .map(
                        (location) => Padding(
                          padding:
                              const EdgeInsets.only(bottom: AppSpacing.md),
                          child: Row(
                            children: [
                              Checkbox(
                                value: _selectedLocation == location,
                                onChanged: (value) {
                                  setState(() {
                                    _selectedLocation = location;
                                  });
                                },
                                activeColor: AppColors.primary,
                              ),
                              Text(
                                location,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: AppSpacing.lg),

                // Buttons
                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton(
                        label: 'Reset',
                        onPressed: () {
                          setState(() {
                            _priceRange = const RangeValues(50, 500);
                            _selectedRating = 0;
                            _selectedLocation = 'All Locations';
                          });
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: PremiumButton(
                        label: 'Apply Filters',
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
