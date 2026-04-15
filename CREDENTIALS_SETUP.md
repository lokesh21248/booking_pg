# 🔑 Supabase Credentials Setup Guide

## Step 1: Login to Supabase Dashboard

1. Visit **https://app.supabase.com**
2. Login with your credentials
3. You'll see your projects list

## Step 2: Select Your Project

1. Click on the project you want to use (or create a new one)
2. You should be on the project dashboard

## Step 3: Navigate to API Settings

1. In the **left sidebar**, click **Settings**
2. In the dropdown menu, click **API**
3. You'll see the API page with all needed credentials

## Step 4: Copy Your Credentials

### 🔗 Project URL
- Look for **"Project URL"** on the API page
- Example: `https://abcdefghijklmnop.supabase.co`
- Click the copy icon next to it
- This goes in: `supabaseUrl`

### 🔐 Anon Key (Public Key)
- Look for **"anon (public)"** section
- The key starts with `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`
- Click the copy icon
- This goes in: `supabaseAnonKey`

⚠️ **IMPORTANT**: 
- The **Anon Key** is PUBLIC and safe to use in Flutter app
- NEVER share the **Service Role Key** - that's SECRET!
- The **Service Role Key** should only be used in backend/server

## Step 5: Update Configuration File

Now update `lib/core/supabase_config.dart`:

### Find these lines:
```dart
static const String supabaseUrl = 'https://YOUR_PROJECT_ID.supabase.co';
static const String supabaseAnonKey = 'YOUR_ANON_KEY';
```

### Replace with your actual credentials:
```dart
static const String supabaseUrl = 'https://abcdefghijklmnop.supabase.co';
static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
```

## Step 6: Verify Database Schema

Your Supabase project must have the database schema set up:

1. In Supabase Dashboard, click **SQL Editor** (left sidebar)
2. Click **New Query**
3. Open `booking-api/supabase/schema.sql` file
4. Copy all the SQL code
5. Paste it into the Supabase SQL editor
6. Click **Run**
7. Wait for completion ✅

## Step 7: Test Connection

Run your Flutter app:
```bash
flutter clean
flutter pub get
flutter run
```

You should see in console: `✅ Supabase initialized successfully`

## 🎯 What Each Credential Does

| Credential | Purpose | Safe? |
|-----------|---------|-------|
| Project URL | Where your database lives | Yes - Public |
| Anon Key | Allows frontend to query with RLS | Yes - Public |
| Service Role | Bypass all RLS (DANGEROUS) | NO - Secret Only! |

## ❌ Troubleshooting

### "Supabase initialization error"
- Check URL and Anon Key are copied correctly
- Remove extra spaces or quotes
- Make sure URL starts with `https://`

### "PostgrestException: 401 Unauthorized"
- Anon Key is incorrect or expired
- Generate a new key in Supabase Settings > API

### "Connection refused"
- Check internet connection
- Verify Supabase service is up: https://status.supabase.com

### "relation does not exist"
- SQL schema hasn't been run
- Go to step 6 and execute schema.sql

## ✅ Credentials Checklist

- [ ] Logged into https://app.supabase.com
- [ ] Selected your project
- [ ] Navigated to Settings > API
- [ ] Copied Project URL
- [ ] Copied Anon Key
- [ ] Updated lib/core/supabase_config.dart
- [ ] Ran SQL schema from schema.sql
- [ ] Ran `flutter pub get`
- [ ] Ran `flutter run` successfully
- [ ] See "✅ Supabase initialized successfully" in console

## 📚 Useful Links

- **Supabase Dashboard**: https://app.supabase.com
- **Supabase Docs**: https://supabase.com/docs
- **Flutter Supabase Package**: https://pub.dev/packages/supabase_flutter
- **Supabase Status**: https://status.supabase.com

## Next Steps

Once connection is working:

1. **Create Auth Screens**
   - Login screen
   - Sign up screen
   - Password reset

2. **Create Home Screen**
   - Display properties list
   - Add search/filter
   - Infinite scroll pagination

3. **Create Booking Flow**
   - Property detail screen
   - Date picker
   - Booking confirmation

4. **Create User Account**
   - View my bookings
   - Submit reviews
   - Manage profile

5. **Add Payments** (Optional)
   - Razorpay integration
   - Payment confirmation

## Support

If you get stuck:
1. Check Supabase status: https://status.supabase.com
2. Read error messages carefully
3. Check Supabase documentation
4. Verify credentials are exactly copied (no spaces!)
