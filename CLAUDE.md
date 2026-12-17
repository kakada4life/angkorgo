# AngkorGo — project guide for Claude

## What this is
AngkorGo is a Cambodia travel app built by a 7-person university team (the PM plus 2 strong devs and 4 beginners).
One Flutter project, three faces chosen by the logged-in user's role:
- **traveler** → phone app: browse places (see/eat/do), mood search (city/mountain/sea/countryside), AI search, bookmarks, My Trip, booking requests, reviews, reports
- **host** → web dashboard (Flutter web, Chrome): listings, photos, booking inbox, review replies, earnings estimate
- **admin** → web dashboard (Flutter web): approve hosts and places, handle reports, suspend users, action log

The PM is a hardware person, not a backend dev. Explain things simply and keep changes small and easy to review.

## Tech
- Flutter (Dart ^3.12), packages: supabase_flutter, google_fonts (Fraunces headings, Work Sans body), flutter_map, latlong2, http, url_launcher
- Backend: Supabase (Postgres + RLS + Auth + Storage + Edge Functions). URL: https://jfdmjetitbejqdjllvys.supabase.co
- The whole database is in `angkorgo-backend/supabase/schema_v1.sql` (later changes: `update_01_…`, `update_02_…`, `update_03_…` in the same folder). **Business rules live in the database** (triggers + RLS), not in Dart.
- Design: Figma file `BwJ0ekXxqLVI5Z0TXGrZJo` ("AngkorGo"). Colors are in `lib/theme/app_colors.dart` (cream, ink, saffron…). Follow the Figma, symmetrical spacing (side padding 20, gap 16).

## Architecture — always follow this
```
table (SQL + RLS) → model (lib/models, fromMap) → repository (lib/data, static methods) → screen/widget (FutureBuilder)
```
1. **Screens never call `Supabase.instance.client` directly.** Only `lib/data/*_repository.dart` does.
2. Need new data? Add a function to a repository (and SQL if needed), then call it from the screen.
3. Database errors are written for users. Catch and show them:
   ```dart
   try { ... } on PostgrestException catch (e) {
     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
   }
   ```
4. Don't re-implement a rule in Dart that the database already enforces (you may add friendly UI hints).

## Repositories (lib/data)
- `places_repository.dart` — fetchAll, fetchByCategory, fetchByMood, search
- `saved_places_repository.dart` — bookmarks
- `profile_repository.dart` — me() (role!), update, changePassword, signOut, applyAsHost, myApplication
- `reviews_repository.dart` — fetchForPlace, myReview, add, edit, delete, reply (host), forMyPlaces (host)
- `bookings_repository.dart` — request, mine, cancel, forMyPlaces (host), accept, decline
- `trip_repository.dart` — My Trip: fetch, add, remove
- `reports_repository.dart` — reportReview, reportPlace, mine, `reportReasons`
- `host_repository.dart` — myPlaces, addPlace, updatePlace, deletePlace, uploadPhoto, deletePhoto, estimatedEarnings
- `admin_repository.dart` — lists + decisions via RPC (decideHostApplication, setPlaceStatus, decideReport, setSuspended, reporterStats)
- `ai_service.dart` — AI search; calls the Edge Function `ai-recommend` (Groq), never the AI directly

## Key business rules (enforced in schema_v1.sql)
- New signup = traveler. Become host by applying; admin approves.
- Host places start `pending`; editing name/desc/photo/mood/category/price sends it back to `pending`.
- Bookings: date only (no time), people ≤ max_people, place must be bookable. Host accepts/declines; traveler can cancel. Traveler and host talk directly by phone/email (no in-app chat).
- Reviews: anyone may review any place (no booking needed). 1 per place, 5 per day, account must be 24h old. Accepted booking → "Verified visit". Hosts reply only, can't edit stars.
- Reports: 5 per day; hosts max 3 open review reports and need a 20+ character explanation. Upheld review report deletes the review.
- Every admin decision is logged in `admin_actions`.
- **Not in v1:** payments / bank accounts (version 2), chat, push notifications.

## Security — never break these
- Never put API keys or secrets in Dart code. The Supabase anon key in main.dart is OK (it's public by design).
- The Groq key lives only as the Supabase secret `GROQ_API_KEY`, used by `angkorgo-backend/supabase/functions/ai-recommend`.
- Every table has RLS. Never disable it or add "allow all" policies.
- Never store bank details.

## Commands
- Run phone app: `flutter run`
- Run web dashboards: `flutter run -d chrome`
- Check code: `flutter analyze`
- Build the traveler Android app: `flutter build apk --release && cp build/app/outputs/flutter-apk/app-release.apk build/AngkorGo.apk` → install `build/AngkorGo.apk` on the phone
- Deploy web dashboards (Firebase Hosting, project `angkorgo-dashboard`): `flutter build web --release && firebase deploy --only hosting` → https://angkorgo-dashboard.web.app
- Database changes: write a new `update_NN_name.sql` in `angkorgo-backend/supabase/`, PM runs it in Supabase → SQL Editor.

## Team workflow
- Tasks are GitHub issues in kakada4life/angkorgo. Plan: `angkorgo-backend/docs/TEAM_PLAN.md`.
- One branch per issue (`git checkout -b b2-my-trip`), then a Pull Request to main.
- Commit messages short and clear. Don't commit `.env` files or scripts with tokens.