# 🚀 Quick Start Guide - Premium UI Components

## Installation & Setup

### Step 1: Import the Design System
```dart
import 'package:booking_pg/core/design_system/design_system.dart';
```

This gives you access to:
- **AppColors** - All brand colors
- **AppSpacing** - Spacing constants
- **AppRadius** - Border radius values
- **AppShadows** - Shadow presets
- **All Components** - 20+ ready-to-use widgets

---

## 🎨 Using Colors

### Getting Brand Colors
```dart
Container(
  color: AppColors.primary,           // Red #E53935
  child: Text(
    'Hello',
    style: TextStyle(
      color: AppColors.white,         // White
    ),
  ),
)
```

### All Available Colors
```dart
AppColors.primary              // #E53935 (Main red)
AppColors.primaryDark          // #B71C1C (Dark red)
AppColors.primaryLight         // #EF5350 (Light red)
AppColors.primaryBackground    // #FEE7E6 (Red tint)
AppColors.background           // #F8F9FA (Light gray)
AppColors.surface              // #FFFFFF (White)
AppColors.textPrimary          // #1E1E1E (Main text)
AppColors.textSecondary        // #777777 (Secondary text)
AppColors.textMuted            // #AAAAAA (Muted text)
AppColors.border               // #E5E7EB (Borders)
AppColors.success              // #10B981 (Green)
AppColors.warning              // #F59E0B (Orange)
AppColors.error                // #E53935 (Red)
```

---

## 📐 Using Spacing

### All Spacing Values
```dart
AppSpacing.xxs // 4px  - Half unit
AppSpacing.xs  // 8px  - Base unit
AppSpacing.sm  // 12px - 1.5x
AppSpacing.md  // 16px - 2x (standard)
AppSpacing.lg  // 20px - 2.5x
AppSpacing.xl  // 24px - 3x
AppSpacing.xxl // 32px - 4x
```

### Common Patterns
```dart
// Screen padding
Padding(
  padding: const EdgeInsets.all(AppSpacing.lg),
  child: child,
)

// Horizontal only
Padding(
  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
  child: child,
)

// Between elements
SizedBox(height: AppSpacing.md)
```

---

## 🔘 Button Examples

### Primary Button (CTA)
```dart
PremiumButton(
  label: 'Book Now',
  onPressed: () { Navigator.pushNamed(context, '/booking'); },
)
```

### With Loading State
```dart
PremiumButton(
  label: 'Processing...',
  onPressed: () {},
  isLoading: true,
)
```

### With Icon
```dart
PremiumButton(
  label: 'Continue',
  icon: Icons.arrow_forward,
  onPressed: () {},
)
```

### Secondary Button
```dart
SecondaryButton(
  label: 'Cancel',
  onPressed: () => Navigator.pop(context),
)
```

### Text Button
```dart
TextOnlyButton(
  label: 'Learn More',
  onPressed: () {},
  underline: true,
)
```

---

## 🏠 Property Card Examples

### Featured Property Card (Vertical)
```dart
PropertyCard(
  imageUrl: 'https://example.com/villa.jpg',
  title: 'Luxury Modern Villa',
  location: 'Bali, Indonesia',
  rating: 4.9,
  reviewCount: 128,
  price: 250.0,
  priceUnit: '/night',
  showBadge: true,
  badgeText: 'Superhost',
  isFavorite: false,
  onTap: () => Navigator.pushNamed(context, '/property-detail'),
  onFavoriteToggle: () { /* Update favorite state */ },
)
```

### Horizontal Property Card (For Lists)
```dart
PropertyCardHorizontal(
  imageUrl: 'https://example.com/villa.jpg',
  title: 'Luxury Villa',
  location: 'Bali',
  rating: 4.9,
  price: 250.0,
  onTap: () => Navigator.pushNamed(context, '/property-detail'),
)
```

---

## 🔍 Search & Filter Examples

### Search Bar
```dart
PremiumSearchBar(
  hintText: 'Search properties...',
  onFilterTap: () {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildFilterModal(),
    );
  },
)
```

### Amenity Filter Chips
```dart
Wrap(
  spacing: AppSpacing.md,
  children: [
    AmenityChip(
      icon: Icons.wifi,
      label: 'WiFi',
      selected: _selectedAmenities.contains('WiFi'),
      onTap: () {
        setState(() {
          _selectedAmenities.toggle('WiFi');
        });
      },
    ),
    // More chips...
  ],
)
```

---

## 💳 Payment & Info Examples

### Price Summary
```dart
PriceSummary(
  pricePerNight: 250.0,
  numberOfNights: 3,      // 3 nights
  serviceFee: 25.0,
  taxAmount: 45.0,
)
```

### Rating Input
```dart
RatingBar(
  initialRating: 0,
  onRatingChanged: (rating) {
    setState(() => _userRating = rating);
  },
)
```

### Review Card
```dart
ReviewCard(
  authorName: 'John Doe',
  authorImage: 'https://example.com/avatar.jpg',
  rating: 5,
  reviewText: 'Amazing stay! Highly recommend!',
  date: '2 weeks ago',
)
```

---

## ℹ️ Information Components

### Info Card (Clickable)
```dart
InfoCard(
  icon: Icons.local_offer_outlined,
  title: 'Price Range',
  description: '\$50 - \$500 per night',
  iconColor: AppColors.primary,
  onTap: () { /* Show price filter */ },
)
```

### Badge
```dart
PremiumBadge(
  label: 'New',
  icon: Icons.star_rounded,
  backgroundColor: AppColors.primaryBackground,
  textColor: AppColors.primary,
)
```

### Status Indicator
```dart
StatusIndicator(
  label: 'Available',
  color: AppColors.success,
  isActive: true,
)
```

### Progress Step
```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    ProgressStep(stepNumber: 1, title: 'Dates', isActive: true),
    ProgressStep(stepNumber: 2, title: 'Guests', isActive: false),
    ProgressStep(stepNumber: 3, title: 'Payment', isActive: false),
  ],
)
```

---

## 🎨 Custom Styling Patterns

### Card with Custom Shadow
```dart
Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(AppRadius.lg),
    color: AppColors.white,
    boxShadow: AppShadows.soft,  // Use soft shadow
  ),
  child: // content
)
```

### Button-like Container
```dart
Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(AppRadius.lg),
    gradient: LinearGradient(
      colors: [AppColors.primary, AppColors.primaryLight],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    boxShadow: AppShadows.primaryShadow,
  ),
  child: // content
)
```

### Input Field
```dart
TextField(
  decoration: InputDecoration(
    filled: true,
    fillColor: AppColors.white,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.md,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: const BorderSide(color: AppColors.border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: const BorderSide(color: AppColors.border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: const BorderSide(
        color: AppColors.primary,
        width: 1.6,
      ),
    ),
    hintText: 'Enter text...',
    hintStyle: TextStyle(color: AppColors.textMuted),
  ),
)
```

---

## 📱 Screen Templates

### Basic Screen Template
```dart
class MyPremiumScreen extends StatefulWidget {
  const MyPremiumScreen({Key? key}) : super(key: key);

  @override
  State<MyPremiumScreen> createState() => _MyPremiumScreenState();
}

class _MyPremiumScreenState extends State<MyPremiumScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('My Screen'),
        backgroundColor: AppColors.background,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Add your components here
            ],
          ),
        ),
      ),
    );
  }
}
```

### Scrollable Screen with Sliver
```dart
class MyScrollableScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 100,
            floating: true,
            pinned: true,
            title: Text('Title'),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            sliver: SliverToBoxAdapter(
              child: Text('Content'),
            ),
          ),
        ],
      ),
    );
  }
}
```

---

## 🎯 Common Use Cases

### Filter Modal
```dart
showModalBottomSheet(
  context: context,
  builder: (context) => PremiumModalBottomSheet(
    title: 'Filters',
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Filter options here
        SizedBox(height: AppSpacing.lg),
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: 'Reset',
                onPressed: () => Navigator.pop(context),
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: PremiumButton(
                label: 'Apply',
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ],
    ),
  ),
);
```

### Property Carousel
```dart
SizedBox(
  height: 320,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    padding: EdgeInsets.only(left: AppSpacing.lg, right: AppSpacing.lg),
    itemCount: properties.length,
    itemBuilder: (context, index) {
      return Padding(
        padding: EdgeInsets.only(right: AppSpacing.lg),
        child: SizedBox(
          width: 260,
          child: PropertyCard(/* ... */),
        ),
      );
    },
  ),
)
```

---

## 🔧 Customization Examples

### Change Brand Color
Update in `lib/core/design_system/foundations/app_colors.dart`:
```dart
static const Color primary = Color(0xFF1F88E5);  // Change to blue
```

### Add New Component
```dart
// Create: lib/core/design_system/components/my_component.dart
class MyComponent extends StatelessWidget {
  const MyComponent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        color: AppColors.white,
        boxShadow: AppShadows.soft,
      ),
      child: // Your widget
    );
  }
}

// Export in design_system.dart
export 'components/my_component.dart';
```

---

## ⚡ Performance Tips

1. **Use const** when possible
   ```dart
   const Padding(padding: EdgeInsets.all(AppSpacing.lg))
   ```

2. **Cache images**
   ```dart
   Image.network(url, cacheHeight: 400, cacheWidth: 400)
   ```

3. **Use ListView.builder** for long lists
   ```dart
   ListView.builder(
     itemCount: items.length,
     itemBuilder: (context, index) => PropertyCard(/* ... */),
   )
   ```

4. **Lazy load** in CustomScrollView
   ```dart
   SliverList(
     delegate: SliverChildBuilderDelegate((_, index) => item),
   )
   ```

---

## 📚 Complete File Reference

- `app_colors.dart` - All colors
- `app_spacing.dart` - Spacing tokens
- `app_radius.dart` - Border radius values
- `app_shadows.dart` - Shadow presets
- `premium_button.dart` - Button components
- `property_card.dart` - Card components
- `premium_widgets.dart` - Search, AppBar, etc.
- `property_components.dart` - Amenity,  Review, Price, etc.

---

## 🎬 See It In Action

Check these ready-made screens:
- `home_screen_premium.dart` - Home with cards & filters
- `property_detail_screen_premium.dart` - Details with gallery
- `search_screen_premium.dart` - Search with advanced filters
- `booking_screen_premium.dart` - Booking checkout flow

---

## 💡 Pro Tips

1. Always use design tokens instead of hardcoded values
2. Group related components in logical screen sections
3. Use SafeArea for notch/status bar handling
4. Test on multiple screen sizes
5. Use CustomScrollView for complex scrolling
6. Keep forms simple and progressive
7. Provide clear feedback for all actions
8. Use animations for smooth transitions

---

## ✅ Checklist for New Screens

- [ ] Use `AppColors` for all colors
- [ ] Use `AppSpacing` for all padding/margins
- [ ] Use `AppRadius` for border radius
- [ ] Use `AppShadows` for elevation
- [ ] Set `backgroundColor: AppColors.background`
- [ ] Use design system components
- [ ] Test on 3-5 screen sizes
- [ ] Verify all text is readable
- [ ] Check color contrast ratios
- [ ] Add proper SafeArea
- [ ] Test dark mode if applicable

---

**Everything you need to build beautiful, consistent screens! 🎨**

For detailed documentation, see `UI_UX_DESIGN_SYSTEM.md`
