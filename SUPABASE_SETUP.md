# Supabase Connection Setup Guide

## Step 1: Get Your Supabase Credentials

1. Go to [Supabase Dashboard](https://app.supabase.com)
2. Click on your project (or create a new one)
3. Click **Settings** in the left sidebar
4. Click **API** tab
5. Copy the following:
   - **Project URL** (e.g., `https://projectid.supabase.co`)
   - **Anon Public Key** (starts with `eyJhbGc...`)

## Step 2: Update Configuration File

Open `lib/config/environment.dart` and replace:

```dart
static const String supabaseUrl = 'https://YOUR_PROJECT_ID.supabase.co';
static const String supabaseAnonKey = 'YOUR_ANON_KEY_HERE';
```

With your actual credentials from Step 1.

## Step 3: Update Supabase Config

Open `lib/core/supabase_config.dart` and update:

```dart
static const String supabaseUrl = 'https://YOUR_PROJECT_ID.supabase.co';
static const String supabaseAnonKey = 'YOUR_ANON_KEY_HERE';
```

## Step 4: Verify Database Schema

Your Supabase project should have these tables already created:

✅ **profiles** - User profiles  
✅ **properties** - Property listings  
✅ **property_images** - Property images  
✅ **bookings** - User bookings  
✅ **reviews** - Property reviews  

If tables don't exist, run the SQL from `booking-api/supabase/schema.sql`:
1. Go to Supabase Dashboard
2. Click **SQL Editor** in left sidebar
3. Click **New Query**
4. Copy and paste the SQL from `schema.sql`
5. Click **Run**

## Step 5: Install Dependencies

```bash
flutter pub get
```

## Step 6: Run the App

```bash
flutter run
```

## Project Structure

```
lib/
├── config/
│   └── environment.dart          # Supabase credentials
├── core/
│   └── supabase_config.dart      # Supabase initialization
├── models/
│   ├── property_model.dart       # Property data model
│   └── booking_model.dart        # Booking data model
├── services/
│   ├── auth_service.dart         # Authentication
│   ├── property_service.dart     # Property operations
│   └── booking_service.dart      # Booking operations
└── main.dart                     # App entry point
```

## Available Services

### AuthService
- `signUp()` - Register new user
- `login()` - Login user
- `logout()` - Logout user
- `updateProfile()` - Update user profile
- `resetPassword()` - Reset password
- `isAuthenticated()` - Check if logged in

### PropertyService
- `getProperties()` - Get properties with pagination
- `searchProperties()` - Search with filters
- `getPropertyDetail()` - Get full property details
- `getPropertiesByCity()` - Filter by city
- `getPropertiesByType()` - Filter by type
- `getCities()` - Get all unique cities
- `getPropertyTypes()` - Get all property types
- `getPriceRange()` - Get min/max prices

### BookingService
- `createBooking()` - Create new booking (uses RPC)
- `getMyBookings()` - Get user's bookings
- `cancelBooking()` - Cancel a booking
- `checkAvailability()` - Check if dates available
- `submitReview()` - Submit property review
- `getPropertyReviews()` - Get property reviews
- `watchMyBookings()` - Real-time booking updates

## Usage Examples

### Authentication
```dart
final authService = AuthService();

// Sign up
try {
  await authService.signUp(
    email: 'user@example.com',
    password: 'password123',
    fullName: 'John Doe',
  );
} catch (e) {
  print('Sign up failed: $e');
}

// Login
try {
  await authService.login(
    email: 'user@example.com',
    password: 'password123',
  );
} catch (e) {
  print('Login failed: $e');
}
```

### Properties
```dart
final propertyService = PropertyService();

// Get properties
final properties = await propertyService.getProperties(page: 1);

// Search properties
final results = await propertyService.searchProperties(
  city: 'Mumbai',
  minPrice: 100,
  maxPrice: 5000,
);

// Get single property
final property = await propertyService.getPropertyDetail(propertyId);
```

### Bookings
```dart
final bookingService = BookingService();

// Check availability
final available = await bookingService.checkAvailability(
  propertyId: propertyId,
  checkIn: DateTime.now().add(Duration(days: 5)),
  checkOut: DateTime.now().add(Duration(days: 10)),
);

// Create booking
if (available) {
  final result = await bookingService.createBooking(
    propertyId: propertyId,
    checkIn: checkInDate,
    checkOut: checkOutDate,
  );
  print('Booking created: ${result['booking_id']}');
}

// Get my bookings
final myBookings = await bookingService.getMyBookings();

// Submit review
await bookingService.submitReview(
  bookingId: bookingId,
  rating: 5,
  comment: 'Great property!',
);
```

## RLS (Row Level Security) Info

All tables have Row Level Security enabled:

- **profiles**: Users can only read/update their own profile
- **properties**: Everyone can read active properties, hosts can write/update
- **bookings**: Guests can only access their own bookings, hosts can view bookings for their properties
- **property_images**: Everyone can read, hosts can create/delete
- **reviews**: Everyone can read, guests can create reviews for completed bookings

## Rate Limiting

Supabase Free tier has rate limits:
- 50 requests per second per IP
- 200,000 requests per month

For production, consider upgrading to Pro tier.

## Troubleshooting

### "Not authenticated" error
- Check if user is logged in with `authService.isAuthenticated()`
- Ensure auth token is valid

### "RLS policy violation" error
- Check Row Level Security policies in Supabase
- Verify user has proper permissions
- Check if JWT token is expired

### "Connection timeout" error
- Check internet connection
- Verify Supabase credentials are correct
- Check if Supabase service is up at status.supabase.com

### Images not loading
- Verify image URLs are correct in database
- Check if property_images bucket exists
- Ensure bucket permissions allow public access

## Next Steps

1. Create authentication screens (login/signup)
2. Create home screen with property list
3. Create property detail screen
4. Create booking screen
5. Create user bookings screen
6. Add payment integration (Razorpay)
7. Build profile/account management screen

## Support

For issues with Supabase, check:
- [Supabase Documentation](https://supabase.com/docs)
- [Supabase Discord Community](https://discord.supabase.com)
- [Supabase GitHub Issues](https://github.com/supabase/supabase/issues)

For Flutter-specific issues:
- [Flutter Documentation](https://flutter.dev/docs)
- [Supabase Flutter Package](https://pub.dev/packages/supabase_flutter)
