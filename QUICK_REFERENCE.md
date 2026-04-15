# ⚡ Supabase Connection - Quick Reference Card

## 🚀 Quick Steps (5 minutes)

### Step 1️⃣: Get Credentials
```
1. Go to https://app.supabase.com
2. Click your project
3. Settings → API
4. Copy "Project URL" 
5. Copy "ANON PUBLIC" key
```

### Step 2️⃣: Update Config File
**Location:** `lib/core/supabase_config.dart`

**Find:**
```dart
static const String supabaseUrl = 'https://YOUR_PROJECT_ID.supabase.co';
static const String supabaseAnonKey = 'YOUR_ANON_KEY';
```

**Replace with:**
```dart
static const String supabaseUrl = 'https://YOUR_ACTUAL_URL.supabase.co';
static const String supabaseAnonKey = 'YOUR_ACTUAL_ANON_KEY';
```

### Step 3️⃣: Setup Database
1. In Supabase, go to **SQL Editor**
2. Click **New Query**
3. Open `booking-api/supabase/schema.sql`
4. Copy all SQL code
5. Paste in Supabase
6. Click **Run**
7. Wait for ✅ completion

### Step 4️⃣: Test Connection
```bash
flutter clean
flutter pub get
flutter run
```

**Expected Output:**
```
✅ Supabase initialized successfully
```

---

## 📋 Checklist

- [ ] Created Supabase account at supabase.com
- [ ] Created/Selected a project
- [ ] Copied Project URL from Settings > API
- [ ] Copied Anon Public Key from Settings > API
- [ ] Updated `lib/core/supabase_config.dart` with URL
- [ ] Updated `lib/core/supabase_config.dart` with Anon Key
- [ ] Ran SQL schema from `booking-api/supabase/schema.sql`
- [ ] Executed `flutter clean`
- [ ] Executed `flutter pub get`
- [ ] Executed `flutter run`
- [ ] See "✅ Supabase initialized successfully" in console
- [ ] No errors appear

---

## 🔑 Credentials Reference

| Item | Where to Find | What to Replace |
|------|---------------|-----------------|
| **Project URL** | Settings → API (blue box) | `supabaseUrl` |
| **Anon Key** | Settings → API (green box, says "ANON PUBLIC") | `supabaseAnonKey` |
| **Service Role Key** | Settings → API (red box) | ❌ DO NOT USE |

---

## ⚠️ Important

### ✅ Safe to Share:
- Project URL
- Anon Key

### ❌ Keep Secret:
- Service Role Key
- Database Password

The **Anon Key** is intentionally public - Flutter apps need it!  
It's secured by Row Level Security (RLS) policies in Supabase.

---

## 🔧 Config File Locations

**Main Config:**
```
lib/core/supabase_config.dart
```

**Backup Config:**
```
lib/config/environment.dart
```

---

## 📱 Services Available

#### `AuthService`
```dart
await authService.login(email: '...', password: '...');
await authService.signUp(email: '...', password: '...', fullName: '...');
await authService.logout();
```

#### `PropertyService`
```dart
var properties = await propertyService.getProperties(page: 1);
var results = await propertyService.searchProperties(city: 'Mumbai');
var property = await propertyService.getPropertyDetail(propertyId);
```

#### `BookingService`
```dart
var available = await bookingService.checkAvailability(...);
var result = await bookingService.createBooking(...);
var bookings = await bookingService.getMyBookings();
await bookingService.submitReview(...);
```

---

## 🆘 Quick Troubleshooting

| Error | Solution |
|-------|----------|
| "Supabase initialization error" | Check URL and Anon Key for typos |
| "401 Unauthorized" | Verify Anon Key is correct and not expired |
| "relation does not exist" | Run schema.sql in Supabase SQL Editor |
| "Connection refused" | Check internet, verify Supabase is up |
| "Cannot find supabase_config.dart" | File is at `lib/core/supabase_config.dart` |

---

## 📚 Full Documentation Files

- **SUPABASE_SETUP.md** - Detailed setup guide
- **CREDENTIALS_SETUP.md** - Step-by-step credentials guide  
- **CREDENTIALS_EXAMPLE.md** - Visual examples and troubleshooting

---

## 🎯 Next After Connection Works

1. **Create Login/Signup Screens**
2. **Build Home Screen** with property list
3. **Property Detail Screen** with images
4. **Booking Flow** (date picker + confirmation)
5. **My Bookings Screen** with review option
6. **User Profile Screen**
7. **Payment Integration** (optional)

---

## 🔗 Useful Links

| Resource | Link |
|----------|------|
| Supabase Dashboard | https://app.supabase.com |
| Supabase Docs | https://supabase.com/docs |
| Flutter Package | https://pub.dev/packages/supabase_flutter |
| Status Page | https://status.supabase.com |

---

## 💡 Pro Tips

1. **Save your credentials somewhere safe** (password manager)
2. **Don't commit Anon Key to public repos** (use .env)
3. **Rotate keys periodically** for security
4. **Monitor API usage** in Supabase dashboard
5. **Use RLS policies** for data security
6. **Enable 2FA** on Supabase account

---

## ✨ You're Ready!

Once you see:
```
✅ Supabase initialized successfully
```

Your app is connected and ready to:
- Authenticate users
- Browse properties
- Create bookings
- Submit reviews
- And more!

Happy coding! 🚀
