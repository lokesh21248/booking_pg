/// EXAMPLE: How your supabase_config.dart should look after adding credentials
/// This is just a reference - DO NOT USE THESE VALUES
/// Replace with YOUR actual credentials from Supabase

/*

// ✅ AFTER YOU ADD YOUR CREDENTIALS, IT SHOULD LOOK LIKE THIS:

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  // EXAMPLE VALUES - Replace these with YOUR Supabase credentials
  static const String supabaseUrl = 'https://abcdefghijklmnop.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFiY2RlZmdoaWprbG1ub3AiLCJyb2xlIjoiYW5vbiIsImlhdCI6MTYxMjM0NTY3OCwiZXhwIjoxOTI3OTIxNjc4fQ.abc123xyz789abc';

  // ... rest of the file remains the same
}

*/

// ============================================
// HOW TO GET YOUR CREDENTIALS:
// ============================================

/*

STEP 1: Go to https://app.supabase.com

STEP 2: Click on your project name

STEP 3: In left sidebar, click "Settings"

STEP 4: Click "API" tab

STEP 5: Look for these sections:

┌─────────────────────────────────────┐
│ Project URL                         │
├─────────────────────────────────────┤
│ https://abcdefghijklmnop.supabase.co│ ← COPY THIS
│ [Copy icon]                         │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ SERVICE ROLE KEY                    │
│ ⚠️ KEEP SECRET - DO NOT USE!        │
├─────────────────────────────────────┤
│ eyJhbGciOiJIUzI1NiIsInR5cCI...     │
└─────────────────────────────────────┘

┌─────────────────────────────────────┐
│ ANON PUBLIC                         │
│ Safe to use in Flutter app ✅       │
├─────────────────────────────────────┤
│ eyJhbGciOiJIUzI1NiIsInR5cCI...     │ ← COPY THIS
│ [Copy icon]                         │
└─────────────────────────────────────┘

STEP 6: Get these TWO values:
   1. Project URL (blue box)
   2. Anon Key (green box)

STEP 7: Open lib/core/supabase_config.dart

STEP 8: Find these lines:
   static const String supabaseUrl = 'https://YOUR_PROJECT_ID.supabase.co';
   static const String supabaseAnonKey = 'YOUR_ANON_KEY';

STEP 9: Replace with YOUR values:
   static const String supabaseUrl = 'https://abcdefghijklmnop.supabase.co';
   static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';

STEP 10: Save the file

STEP 11: Run in terminal:
   flutter clean
   flutter pub get
   flutter run

STEP 12: Check console for:
   ✅ Supabase initialized successfully

All done! 🎉

*/

// ============================================
// VISUAL EXAMPLE
// ============================================

/*

Your Supabase Dashboard looks like:

┌────────────────────────────────────────────┐
│ Supabase Dashboard                         │
├────────────────────────────────────────────┤
│                                            │
│ Left Sidebar:                              │
│ • Dashboard                                │
│ • SQL Editor                               │
│ • Database                                 │
│ • Auth                                     │
│ • Storage                                  │
│ • Settings        ← CLICK HERE             │
│   └─ API          ← THEN CLICK HERE        │
│   └─ Billing                               │
│   └─ Team                                  │
│                                            │
│ Main Panel (After clicking Settings > API):
│                                            │
│ Project URL                                │
│ https://xyz.supabase.co          [Copy]   │
│                                            │
│ SERVICE ROLE KEY (SECRET!)                 │
│ [Redacted key...            ]    [Copy]   │
│                                            │
│ ANON PUBLIC KEY              [Copy]   │
│ eyJhbGciOiJIUzI1N...         [Copy]   │
│                                            │
└────────────────────────────────────────────┘

Copy the URL and ANON PUBLIC KEY into supabase_config.dart

*/

// ============================================
// SECURITY REMINDER
// ============================================

/*

✅ SAFE to commit to git:
   - Project URL
   - Anon Key

❌ NEVER commit to git:
   - Service Role Key
   - Database Password
   - API Secrets

The Anon Key is PUBLIC by design - it's the frontend key.
It has limited permissions due to Row Level Security (RLS) policies.

*/

// ============================================
// TROUBLESHOOTING
// ============================================

/*

Problem: "Supabase initialization error"
Solution: 
  1. Check URL doesn't have typos
  2. Check Anon Key is complete (very long string)
  3. Remove any extra spaces or quotes
  4. Make sure URL starts with https://

Problem: "PostgrestException: 401"
Solution:
  1. Verify Anon Key is correct
  2. Check key hasn't expired
  3. Generate new key in Supabase Settings > API

Problem: "relation does not exist"
Solution:
  1. Database schema hasn't been created
  2. Go to Supabase SQL Editor
  3. Paste and run schema.sql file
  4. Wait for completion

Problem: Can't find Settings > API
Solution:
  1. Make sure you're logged in to supabase.com
  2. Make sure you selected a project
  3. Look in left sidebar for "Settings" gear icon
  4. Click on "API" under Settings

*/

// ============================================
// NEXT STEPS
// ============================================

/*

Once Supabase is connected:

1. Update supabase_config.dart with credentials ✓
2. Hold the database schema in Supabase
3. Create auth screens (login/signup)
4. Create home screen with properties list
5. Implement property details screen
6. Build booking flow
7. Add payment integration

See SUPABASE_SETUP.md for detailed documentation.

*/
