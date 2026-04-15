import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/design_system/design_system.dart';

class HomeScreenPremium extends StatefulWidget {
  const HomeScreenPremium({Key? key}) : super(key: key);

  @override
  State<HomeScreenPremium> createState() => _HomeScreenPremiumState();
}

class _HomeScreenPremiumState extends State<HomeScreenPremium> {
  final TextEditingController _searchController = TextEditingController();
  List<String> selectedAmenities = [];

  final List<Map<String, dynamic>> featuredProperties = [
    {
      'id': 1,
      'title': 'Luxury Modern Villa',
      'location': 'Bali, Indonesia',
      'rating': 4.9,
      'reviewCount': 128,
      'price': 250.0,
      'image':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=400&h=300&fit=crop',
      'badge': 'Superhost',
      'isFavorite': false,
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
      'badge': 'New',
      'isFavorite': true,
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
      'badge': 'Popular',
      'isFavorite': false,
    },
  ];

  final List<Map<String, dynamic>> allProperties = [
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
    {
      'id': 5,
      'title': 'Mediterranean House',
      'location': 'Santorini, Greece',
      'rating': 4.8,
      'reviewCount': 205,
      'price': 280.0,
      'image':
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=400&h=300&fit=crop',
    },
    {
      'id': 6,
      'title': 'Tokyo Studio',
      'location': 'Tokyo, Japan',
      'rating': 4.5,
      'reviewCount': 176,
      'price': 120.0,
      'image':
          'https://images.unsplash.com/photo-1493246507139-91e8fad9978e?w=400&h=300&fit=crop',
    },
  ];

  final List<Map<String, dynamic>> amenities = [
    {'icon': Icons.wifi, 'label': 'WiFi'},
    {'icon': Icons.ac_unit, 'label': 'AC'},
    {'icon': Icons.kitchen, 'label': 'Kitchen'},
    {'icon': Icons.pool, 'label': 'Pool'},
    {'icon': Icons.pets, 'label': 'Pets'},
    {'icon': Icons.local_parking, 'label': 'Parking'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // App Bar / Header
          SliverAppBar(
            expandedHeight: 180,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.background,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.lg,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Discover Amazing Places',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Find your perfect stay, anywhere in the world',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Search Bar
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            sliver: SliverToBoxAdapter(
              child: PremiumSearchBar(
                hintText: 'Search properties...',
                controller: _searchController,
                onFilterTap: () {
                  _showFilterSheet();
                },
              ),
            ),
          ),

          // Featured Section
          SliverPadding(
            padding: const EdgeInsets.only(
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              top: AppSpacing.md,
              bottom: AppSpacing.md,
            ),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Featured Properties',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),

          // Featured Properties Carousel
          SliverToBoxAdapter(
            child: SizedBox(
              height: 320,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(
                  left: AppSpacing.lg,
                  right: AppSpacing.lg,
                ),
                itemCount: featuredProperties.length,
                itemBuilder: (context, index) {
                  final property = featuredProperties[index];
                  return Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.lg),
                    child: SizedBox(
                      width: 260,
                      child: PropertyCard(
                        imageUrl: property['image'],
                        title: property['title'],
                        location: property['location'],
                        rating: property['rating'],
                        reviewCount: property['reviewCount'],
                        price: property['price'],
                        isFavorite: property['isFavorite'],
                        showBadge: true,
                        badgeText: property['badge'],
                        onTap: () {
                          Navigator.pushNamed(context, '/property-detail');
                        },
                        onFavoriteToggle: () {},
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Amenities Filter Section
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Filter by Amenities',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.md,
                    runSpacing: AppSpacing.md,
                    children: amenities.map((amenity) {
                      final isSelected = selectedAmenities.contains(amenity['label']);
                      return AmenityChip(
                        icon: amenity['icon'],
                        label: amenity['label'],
                        selected: isSelected,
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              selectedAmenities.remove(amenity['label']);
                            } else {
                              selectedAmenities.add(amenity['label']);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),

          // All Properties Section
          SliverPadding(
            padding: const EdgeInsets.only(
              left: AppSpacing.lg,
              right: AppSpacing.lg,
              top: AppSpacing.lg,
            ),
            sliver: SliverToBoxAdapter(
              child: Text(
                'All Properties',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),

          // All Properties Grid
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: AppSpacing.lg,
                crossAxisSpacing: AppSpacing.lg,
                childAspectRatio: 0.85,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final property = allProperties[index];
                  return PropertyCard(
                    imageUrl: property['image'],
                    title: property['title'],
                    location: property['location'],
                    rating: property['rating'],
                    reviewCount: property['reviewCount'],
                    price: property['price'],
                    onTap: () {
                      Navigator.pushNamed(context, '/property-detail');
                    },
                    onFavoriteToggle: () {},
                  );
                },
                childCount: allProperties.length,
              ),
            ),
          ),

          // Bottom spacing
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

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => PremiumModalBottomSheet(
        title: 'Filters',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InfoCard(
              icon: Icons.price_change_outlined,
              title: 'Price Range',
              description: '\$50 - \$500 per night',
              onTap: () {},
            ),
            const SizedBox(height: AppSpacing.md),
            InfoCard(
              icon: Icons.star_outlined,
              title: 'Rating',
              description: '4.0+ stars',
              onTap: () {},
            ),
            const SizedBox(height: AppSpacing.md),
            InfoCard(
              icon: Icons.location_on_outlined,
              title: 'Distance',
              description: 'Within 10 km',
              onTap: () {},
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    label: 'Reset',
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: PremiumButton(
                    label: 'Apply',
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
