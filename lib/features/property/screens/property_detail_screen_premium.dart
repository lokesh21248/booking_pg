import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/design_system/design_system.dart';

class PropertyDetailScreenPremium extends StatefulWidget {
  const PropertyDetailScreenPremium({Key? key}) : super(key: key);

  @override
  State<PropertyDetailScreenPremium> createState() =>
      _PropertyDetailScreenPremiumState();
}

class _PropertyDetailScreenPremiumState
    extends State<PropertyDetailScreenPremium> {
  bool _isFavorite = false;
  int _selectedImageIndex = 0;

  final List<String> images = [
    'https://images.unsplash.com/photo-1566073771259-6a8506099945?w=600&h=400&fit=crop',
    'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=600&h=400&fit=crop',
    'https://images.unsplash.com/photo-1570129477492-45ac003001a5?w=600&h=400&fit=crop',
  ];

  final List<Map<String, dynamic>> amenities = [
    {'icon': Icons.wifi, 'label': 'WiFi'},
    {'icon': Icons.ac_unit, 'label': 'Air Conditioning'},
    {'icon': Icons.kitchen, 'label': 'Kitchen'},
    {'icon': Icons.pool, 'label': 'Swimming Pool'},
    {'icon': Icons.local_parking, 'label': 'Free Parking'},
    {'icon': Icons.local_laundry_service, 'label': 'Washer'},
  ];

  final List<Map<String, dynamic>> reviews = [
    {
      'author': 'John Doe',
      'avatar':
          'https://api.ui-avatars.com/api/?name=John+Doe&background=E53935&color=fff',
      'rating': 5,
      'text':
          'Amazing property! The location is perfect and the host is very responsive. Highly recommend!',
      'date': '2 weeks ago',
    },
    {
      'author': 'Jane Smith',
      'avatar':
          'https://api.ui-avatars.com/api/?name=Jane+Smith&background=E53935&color=fff',
      'rating': 4,
      'text':
          'Great stay overall. The place is clean and well-maintained. Would visit again!',
      'date': '1 month ago',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 0,
            floating: true,
            pinned: true,
            backgroundColor: AppColors.background,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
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
            actions: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    color: AppColors.white,
                    boxShadow: AppShadows.soft,
                  ),
                  child: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? AppColors.primary : AppColors.gray400,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),

          // Image Gallery
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Main Image
                Stack(
                  children: [
                    Container(
                      height: 300,
                      color: AppColors.surfaceMuted,
                      child: Image.network(
                        images[_selectedImageIndex],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
                // Image Carousel
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: SizedBox(
                    height: 80,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: images.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedImageIndex = index;
                            });
                          },
                          child: Container(
                            width: 80,
                            margin: index != images.length - 1
                                ? const EdgeInsets.only(right: AppSpacing.md)
                                : const EdgeInsets.only(right: 0),
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(AppRadius.md),
                              border: Border.all(
                                color:
                                    _selectedImageIndex == index
                                        ? AppColors.primary
                                        : AppColors.border,
                                width: 2,
                              ),
                              boxShadow: AppShadows.soft,
                            ),
                            child: ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(AppRadius.md),
                              child: Image.network(
                                images[index],
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Property Info
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Luxury Modern Villa',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on_outlined,
                                size: 16,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Bali, Indonesia',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(AppRadius.xl),
                          color: AppColors.primaryBackground,
                          border: Border.all(
                            color: AppColors.primaryLight,
                          ),
                        ),
                        child: Text(
                          'Superhost',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  // Rating and Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 18,
                            color: Color(0xFFFFD700),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '4.9',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '(128 reviews)',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '\$250',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                          Text(
                            '/night',
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Description
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'About this place',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Experience the ultimate tropical luxury in this stunning modern villa overlooking the Bali coastline. '
                    'Perfect for families and groups looking for an unforgettable getaway with premium amenities and breathtaking views.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Amenities Section
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Amenities',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.lg,
                    runSpacing: AppSpacing.lg,
                    children: amenities
                        .map(
                          (amenity) => SizedBox(
                            width: MediaQuery.of(context).size.width / 2 - 24,
                            child: Row(
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets.all(AppSpacing.sm),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.md,
                                    ),
                                    color: AppColors.primaryBackground,
                                  ),
                                  child: Icon(
                                    amenity['icon'],
                                    color: AppColors.primary,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Text(
                                    amenity['label'],
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 14,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),

          // Reviews Section
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Reviews',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      TextOnlyButton(
                        label: 'View All',
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  ...reviews
                      .map(
                        (review) => Padding(
                          padding: const EdgeInsets.only(
                            bottom: AppSpacing.md,
                          ),
                          child: ReviewCard(
                            authorName: review['author'],
                            authorImage: review['avatar'],
                            rating: review['rating'].toDouble(),
                            reviewText: review['text'],
                            date: review['date'],
                          ),
                        ),
                      )
                      .toList(),
                ],
              ),
            ),
          ),

          // Price Summary
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.md),
                  PriceSummary(
                    pricePerNight: 250.0,
                    numberOfNights: 3,
                    serviceFee: 25.0,
                    taxAmount: 45.0,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
          ),

          // Booking Button
          SliverFillRemaining(
            hasScrollBody: false,
            child: Column(
              children: [
                Expanded(
                  child: Container(),
                ),
                Container(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    boxShadow: AppShadows.lifted,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(AppRadius.lg),
                      topRight: Radius.circular(AppRadius.lg),
                    ),
                  ),
                  child: SafeArea(
                    child: PremiumButton(
                      label: 'Book Now',
                      onPressed: () {
                        Navigator.pushNamed(context, '/booking');
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
