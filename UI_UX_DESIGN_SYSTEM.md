# 🎨 Premium Property Booking App - UI/UX Design System

## Overview
This is a complete, production-ready design system for a premium property booking application (similar to Airbnb/OYO). The system is built with Flutter and follows modern UI/UX principles with a focus on minimalism, premium feel, and user delight.

---

## 📐 Design System Structure

### 1. **Color Palette**

#### Primary Colors
```
Primary Red:       #E53935 (Primary brand color)
Primary Dark:      #B71C1C (Secondary/darker variant)
Primary Light:     #EF5350 (Lighter variant for backgrounds)
Primary Background: #FEE7E6 (Very light background tint)
```

#### Neutral & Text
```
Background:        #F8F9FA (Main background - soft white)
Surface:          #FFFFFF (Card backgrounds)
Surface Subtle:   #FBFBFC
Surface Muted:    #F3F4F5

Text Primary:     #1E1E1E (Main text)
Text Secondary:   #777777 (Secondary text)
Text Muted:       #AAAAAA (Tertiary text)
```

#### Semantic Colors
```
Success:          #10B981 (Success states)
Warning:          #F59E0B (Warning states)
Error:            #E53935 (Error states - same as primary red)
Info:             #3B82F6 (Informational states)
```

### 2. **Spacing System (8pt base)**

The app uses an 8-point spacing system for consistency:

```dart
static const double xxs = 4;     // Half spacing
static const double xs = 8;      // Base unit
static const double sm = 12;     // 1.5x base
static const double md = 16;     // 2x base (standard padding)
static const double lg = 20;     // 2.5x base
static const double xl = 24;     // 3x base
static const double xxl = 32;    // 4x base
static const double xxxl = 40;   // 5x base
```

### 3. **Border Radius (Premium Curves)**

```dart
static const double xs = 8;     // Small elements
static const double sm = 12;    // Cards, chips
static const double md = 16;    // Standard radius
static const double lg = 20;    // Large elements
static const double xl = 24;    // Large cards
static const double pill = 999; // Pill-shaped buttons
```

### 4. **Shadow System (Subtle & Premium)**

Three shadow levels for depth:

```dart
// Soft (Cards, default elements)
soft: [
  BoxShadow(
    color: Color(0x08000000),
    blurRadius: 12,
    offset: Offset(0, 4),
  ),
]

// Medium (Elevated content)
medium: [
  BoxShadow(color: Color(0x0A000000), blurRadius: 16, offset: Offset(0, 6)),
  BoxShadow(color: Color(0x06000000), blurRadius: 4, offset: Offset(0, 2)),
]

// Lifted (Floating elements, modals)
lifted: [
  BoxShadow(color: Color(0x12000000), blurRadius: 24, offset: Offset(0, 12)),
  BoxShadow(color: Color(0x08000000), blurRadius: 8, offset: Offset(0, 4)),
]
```

### 5. **Typography**

All typography uses **Plus Jakarta Sans** font family:

```dart
Display Large:   40px, w700, -1.2 letterSpacing (Page headlines)
Display Medium:  32px, w700, -0.8 letterSpacing (Section titles)
Headline Large:  28px, w700, -0.5 letterSpacing
Headline Medium: 24px, w700 (Main headings)
Headline Small:  20px, w700

Title Large:     18px, w600 (Subheadings)
Title Medium:    16px, w600
Title Small:     14px, w600

Body Large:      16px, w400, 1.5 height (Main body text)
Body Medium:     14px, w400, 1.43 height
Body Small:      12px, w400, 1.33 height

Label Large:     14px, w600 (Button labels)
Label Medium:    12px, w600
Label Small:     11px, w600
```

---

## 🧩 Component Library

### Button Components

#### 1. **PremiumButton**
The primary call-to-action button with gradient and shadow.

**Features:**
- Gradient background (primary red)
- Soft shadow for elevation
- Scale animation on press
- Loading state support
- Disabled state with gray gradient
- Optional icon support

```dart
PremiumButton(
  label: 'Book Now',
  onPressed: () {},
  isLoading: false,
  icon: Icons.arrow_forward,
)
```

#### 2. **SecondaryButton**
Outlined button for secondary actions.

**Features:**
- White background with border
- No shadow
- Icon support
- Disabled state

```dart
SecondaryButton(
  label: 'Learn More',
  onPressed: () {},
  icon: Icons.info_outlined,
)
```

#### 3. **TextOnlyButton**
Tertiary button for minimal actions.

```dart
TextOnlyButton(
  label: 'Skip for now',
  onPressed: () {},
  underline: true,
)
```

---

### Card Components

#### 1. **PropertyCard**
Vertical property listing card with image, rating, and price.

**Features:**
- Hero image with favorite toggle
- Optional badge (New, Superhost, Popular)
- Title, location, rating, review count
- Price display with unit
- Soft shadow

```dart
PropertyCard(
  imageUrl: 'https://...',
  title: 'Luxury Villa',
  location: 'Bali, Indonesia',
  rating: 4.9,
  reviewCount: 128,
  price: 250.0,
  showBadge: true,
  badgeText: 'Superhost',
  onTap: () {},
  onFavoriteToggle: () {},
)
```

#### 2. **PropertyCardHorizontal**
Horizontal property card for carousels and lists.

**Features:**
- Smaller, space-efficient design
- Quick view of key information
- Perfect for scrollable lists

```dart
PropertyCardHorizontal(
  imageUrl: 'https://...',
  title: 'Luxury Villa',
  location: 'Bali, Indonesia',
  rating: 4.9,
  price: 250.0,
  onTap: () {},
)
```

---

### Search & Navigation Components

#### 1. **PremiumSearchBar**
Search input with filter icon.

**Features:**
- Search icon prefix
- Filter button suffix
- Soft shadow
- Premium styling

```dart
PremiumSearchBar(
  hintText: 'Search properties...',
  onFilterTap: () { /* show filters */ },
)
```

#### 2. **PremiumAppBar**
Custom app bar with back button and actions.

**Features:**
- Transparent background
- Custom back button with shadow
- Flexible title styling
- Action buttons support

```dart
PremiumAppBar(
  title: 'Property Details',
  showBackButton: true,
  actions: [Icon(Icons.share)],
)
```

---

### Information Components

#### 1. **InfoCard**
Info display with icon and click action.

**Features:**
- Icon with background color
- Title and description
- Optional tap action
- Arrow indicator for clickable items

```dart
InfoCard(
  icon: Icons.local_offer,
  title: 'Price Range',
  description: '\$50 - \$500',
  onTap: () {},
)
```

#### 2. **AmenityChip**
Toggleable chip for amenities/filters.

**Features:**
- Icon + label
- Selected/unselected states
- Dynamic color change

```dart
AmenityChip(
  icon: Icons.wifi,
  label: 'WiFi',
  selected: true,
  onTap: () {},
)
```

#### 3. **ReviewCard**
Display user reviews with rating.

**Features:**
- User avatar and name
- Date
- Star rating
- Review text
- Soft shadow

```dart
ReviewCard(
  authorName: 'John Doe',
  authorImage: 'https://...',
  rating: 5,
  reviewText: 'Amazing property!',
  date: '2 weeks ago',
)
```

---

### Data Display Components

#### 1. **PriceSummary**
Break down of pricing.

**Features:**
- Per-night pricing display
- Multiple line items
- Service fee section
- Tax section
- Total calculation

```dart
PriceSummary(
  pricePerNight: 250.0,
  numberOfNights: 3,
  serviceFee: 25.0,
  taxAmount: 45.0,
)
```

#### 2. **RatingBar**
Interactive 5-star rating input.

**Features:**
- Interactive star selection
- Callback on rating change
- Yellow star color (#FFD700)

```dart
RatingBar(
  initialRating: 4,
  onRatingChanged: (rating) {},
)
```

#### 3. **StatusIndicator**
Show status with color indicator.

**Features:**
- Colored dot indicator
- Label text
- Active/inactive states

```dart
StatusIndicator(
  label: 'Available',
  color: AppColors.success,
  isActive: true,
)
```

#### 4. **ProgressStep**
Multi-step progress indicator.

**Features:**
- Step number or completion checkmark
- Title
- Active/completed states

```dart
ProgressStep(
  stepNumber: 1,
  title: 'Payment',
  isActive: true,
  isCompleted: false,
)
```

---

### Premium Widgets

#### 1. **PremiumBadge**
Small badge/tag component.

**Features:**
- Optional icon
- Customizable colors
- Compact style

```dart
PremiumBadge(
  label: 'New',
  icon: Icons.star_rounded,
  backgroundColor: AppColors.primaryBackground,
)
```

#### 2. **PremiumModalBottomSheet**
Premium bottom sheet dialog.

**Features:**
- Drag handle at top
- Title
- Content padding
- Curved top borders

```dart
PremiumModalBottomSheet(
  title: 'Filters',
  child: Column(children: [...]),
)
```

#### 3. **DividerWithText**
Visual divider with centered text.

```dart
DividerWithText(text: 'or')
```

---

## 📱 Screen Examples

### 1. **Home Screen** (`home_screen_premium.dart`)
- Featured properties carousel
- Amenity filter chips
- Grid of all properties
- Bottom filter modal

**Key Features:**
- SliverAppBar with expandable header
- Horizontal scrolling featured section
- Response filter interface

### 2. **Property Detail Screen** (`property_detail_screen_premium.dart`)
- Full-screen image gallery
- Thumbnail carousel
- Property info section
- Amenities grid
- Reviews section
- Price breakdown
- Booking button

**Key Features:**
- CustomScrollView for smooth scrolling
- Floating action buttons
- Image carousel with selection
- Comprehensive pricing display

### 3. **Search Screen** (`search_screen_premium.dart`)
- Search bar with filters
- Filter pills/badges
- Horizontal property cards list
- Advanced filter modal
- Price range slider
- Rating filter
- Location filter

**Key Features:**
- DraggableScrollableSheet for filters
- Responsive price slider
- Multi-select location filter

### 4. **Booking Screen** (`booking_screen_premium.dart`)
- Progress steps indicator
- Property preview card
- Date selection
- Guest and bedroom selectors
- Price summary
- Terms & conditions checkbox
- Sticky booking button

**Key Features:**
- Step-by-step checkout flow
- Increment/decrement controls
- Real-time price calculation
- Sticky bottom navigation bar

---

## 🎯 Design Principles

### 1. **Minimalism**
- Clean layouts with plenty of whitespace
- Remove clutter and unnecessary elements
- Focus on important information

### 2. **Premium Feel**
- Soft, subtle shadows
- High-quality colors and typography
- Generous spacing (8pt grid)
- Smooth animations and transitions

### 3. **Consistency**
- Use design tokens throughout
- Reuse components
- Maintain color hierarchy
- Follow spacing rules

### 4. **User Delight**
- Smooth animations on interactions
- Clear feedback on actions
- Helpful error states
- Intuitive navigation

### 5. **Accessibility**
- High contrast text (#1E1E1E on white)
- Adequate tap targets (minimum 48x48 pts)
- Clear label text
- Meaningful icons

---

## 🚀 Usage & Best Practices

### Importing Components
```dart
import 'package:booking_pg/core/design_system/design_system.dart';

// Now you have access to:
// - AppColors
// - AppSpacing
// - AppRadius
// - AppShadows
// - All components
```

### Creating New Screens
```dart
class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background, // Use design tokens
      appBar: AppBar(
        // Customize with design system colors
        backgroundColor: AppColors.background,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg), // Use spacing
          child: Column(
            children: [
              // Use components from design system
              PremiumButton(
                label: 'Action',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### Color Usage Rules
- **Primary Red (#E53935)**: Main CTAs, key highlights, active states
- **Dark Red (#B71C1C)**: Hover states, darker emphasis
- **Text Primary (#1E1E1E)**: Main body text
- **Text Secondary (#777777)**: Secondary information
- **Gray scales**: Disabled states, borders, muted content

### Spacing Rules
- Minimum padding inside components: `AppSpacing.md` (16px)
- Space between sections: `AppSpacing.lg` (20px) or `AppSpacing.xl` (24px)
- Space between elements in a row: `AppSpacing.md` (16px)
- Horizontal screen padding: `AppSpacing.lg` (20px)

### Component States
- **Default**: Normal state with soft shadow
- **Hover**: Slight color change or scale
- **Active/Selected**: Primary color highlight
- **Disabled**: Gray colors, opacity 0.5
- **Loading**: Spinner indicator

---

## 📊 Color Reference Chart

| Color | Hex | Usage |
|-------|-----|-------|
| Primary | #E53935 | CTAs, highlights, active states |
| Primary Dark | #B71C1C | Secondary actions, deeper emphasis |
| Primary Light | #EF5350 | Hover states, lighter UI |
| Background | #F8F9FA | Screen backgrounds |
| Surface | #FFFFFF | Cards, containers |
| Text Primary | #1E1E1E | Main text content |
| Text Secondary | #777777 | Secondary information |
| Text Muted | #AAAAAA | Placeholder, tertiary text |
| Success | #10B981 | Success messages |
| Warning | #F59E0B | Warning messages |
| Error | #E53935 | Error messages |
| Border | #E5E7EB | Dividers, borders |
| Gold | #FFD700 | Star ratings |

---

## ✨ Animations & Transitions

- Button press: 600ms scale animation (0.96x)
- Color transitions: 300ms smooth change
- Page transitions: Material/Cupertino navigation
- Scroll animations: Implicit scroll physics
- Favorite toggle: Quick 200ms state change

---

## 🔧 Extending the Design System

### Adding a New Color
```dart
// In app_colors.dart
static const Color newColor = Color(0xFF...);
```

### Adding a New Component
```dart
// 1. Create new file in components/
// 2. Create StatelessWidget or StatefulWidget
// 3. Use design tokens from app_colors.dart, etc.
// 4. Export from design_system.dart
```

### Creating a New Screen
```dart
// Use PremiumAppBar, PremiumButton, PropertyCard, etc.
// Follow spacing and color conventions
// Test on multiple screen sizes
```

---

## 📱 Responsive Design

The design system uses flexible widgets:
- **CustomScrollView** for scrollable content
- **Expanded/Flexible** for flexible layouts
- **MediaQuery** for responsive sizing
- **SafeArea** for notch/status bar handling
- **LayoutBuilder** for complex responsive layouts

---

## 🎬 Demo Screens

The following premium screens are ready to use:

1. ✅ **Home Screen** - Featured properties, filters
2. ✅ **Property Detail Screen** - Full property view
3. ✅ **Search Screen** - Advanced search & filters
4. ✅ **Booking Screen** - Multi-step checkout
5. ✅ **Premium Components** - All 20+ components

---

## 🎨 Next Steps

To integrate these screens into your router:

```dart
// In app_router.dart
GoRoute(
  path: '/home',
  builder: (context, state) => const HomeScreenPremium(),
),
GoRoute(
  path: '/property-detail',
  builder: (context, state) => const PropertyDetailScreenPremium(),
),
GoRoute(
  path: '/search',
  builder: (context, state) => const SearchScreenPremium(),
),
GoRoute(
  path: '/booking',
  builder: (context, state) => const BookingScreenPremium(),
),
```

---

## 📚 Resources

- **Font**: Plus Jakarta Sans (Google Fonts)
- **Icons**: Material Icons, Iconsax
- **State Management**: BLoC pattern (flutter_bloc)
- **Navigation**: GoRouter
- **Images**: Unsplash APIs used for demo

---

**Design System Version**: 1.0.0  
**Last Updated**: April 15, 2026  
**Status**: ✅ Production Ready
