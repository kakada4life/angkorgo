#!/usr/bin/env bash
# Creates all AngkorGo API tasks as GitHub Issues.
# Run from inside your angkorgo folder:  bash create_issues.sh
set -e

REPO="kakada4life/angkorgo"

# Labels (--force = no error if they already exist)
gh label create api        --repo "$REPO" --color "D9840A" --description "Backend / Supabase task" --force
gh label create beginner   --repo "$REPO" --color "3B7A57" --description "Good first task" --force
gh label create medium     --repo "$REPO" --color "E4A02E" --description "Medium difficulty" --force
gh label create hard       --repo "$REPO" --color "B60205" --description "Strong teammate only" --force
gh label create traveler   --repo "$REPO" --color "17A6B5" --description "Phone app (traveler)" --force
gh label create host       --repo "$REPO" --color "7A1FA0" --description "Host web dashboard" --force
gh label create admin      --repo "$REPO" --color "2A2118" --description "Admin web dashboard" --force
gh label create security   --repo "$REPO" --color "000000" --description "Security" --force

new_issue() {
  local title="$1"; local labels="$2"
  gh issue create --repo "$REPO" --title "$title" --label "$labels" --body-file -
  echo "created: $title"
}

# ---------------------------------------------------------------- 1
new_issue "[API 1] User profiles and roles" "api,medium" <<'EOF'
**Do first: most other tasks depend on this.**

## Goal
Every user gets a profile with a role, so the app knows who is a traveler, host or admin.

## Database
Table `profiles`:
- `user_id` uuid, primary key, references `auth.users(id)` on delete cascade
- `full_name` text, `avatar_url` text, `phone` text
- `role` text, default `traveler` (allowed: `traveler`, `host`, `admin`)
- `suspended` boolean, default false
- `created_at` timestamptz, default now()

Trigger: on signup, insert a profile row automatically.

## Business rules
- A user can read and edit **their own** profile.
- A user can **never** change their own `role` or `suspended`.

## Repository: `lib/data/profile_repository.dart`
- `getMyProfile()`
- `updateProfile({fullName, phone, avatarUrl})`

## Done when
- New signup → profile row with role `traveler` appears.
- A user cannot make themselves admin.

SQL file: `supabase/profiles.sql`. Follow `docs/HOW_TO_ADD_AN_API.md`.
EOF

# ---------------------------------------------------------------- 2
new_issue "[API 2] is_admin() and is_host() helper functions" "api,hard,security" <<'EOF'
**Needs:** #1

## Goal
Two SQL functions that every host/admin security rule will use.

## Database
- `is_admin()` returns true if the logged-in user's profile role is `admin`
- `is_host()` returns true if role is `host` or `admin`
- Use `security definer` and `set search_path = public`

## Business rules
- Suspended users return false for both.

## Done when
- A normal traveler gets `false` from both.
- Changing a test user's role to `admin` in the dashboard makes `is_admin()` true.

SQL file: `supabase/roles.sql`.
EOF

# ---------------------------------------------------------------- 3
new_issue "[API 3] Finish Reviews + report a review" "api,beginner,traveler" <<'EOF'
## Goal
Merge the Reviews example, then let users report bad reviews.

## Database
- Run `supabase/reviews.sql` (already written).
- New table `review_reports`: `report_id`, `review_id` (fk, cascade), `reporter_id` (default auth.uid()), `reason` text, `status` (`open` / `dismissed` / `removed`, default `open`), `created_at`.

## Business rules
- One user can report the same review only once (unique on `review_id, reporter_id`).
- You cannot report your own review.
- Only admins can read reports (after #2).

## Repository: add to `lib/data/reviews_repository.dart`
- `reportReview(reviewId, reason)`

## Done when
- Reporting twice gives an error the app can show nicely.
EOF

# ---------------------------------------------------------------- 4
new_issue "[API 4] My Trip" "api,beginner,traveler" <<'EOF'
## Goal
Travelers build a trip plan: a list of places with dates (Figma screen: "my trip").

## Database
Table `trip_items`: `item_id`, `user_id` (default auth.uid()), `place_id` (fk, cascade), `visit_date` date, `note` text, `created_at`.

## Business rules
- Users only see and change **their own** trip.
- The same place can't be added twice on the same date (unique `user_id, place_id, visit_date`).

## Repository: `lib/data/trip_repository.dart`
- `fetchMyTrip()`: sorted by `visit_date`, includes place details (join like `saved_places`)
- `addToTrip(placeId, visitDate, note)`
- `removeFromTrip(itemId)`

## Done when
- User A can't see user B's trip.
EOF

# ---------------------------------------------------------------- 5
new_issue "[API 5] Booking requests" "api,medium,traveler" <<'EOF'
**Needs:** #8 (places need a `host_id`)

## Goal
Travelers send a booking request to a place's host (Figma screen: "request book").
Check the Figma screen for any extra fields.

## Database
Table `bookings`: `booking_id`, `place_id` (fk), `user_id` (default auth.uid()), `host_id` (copied from the place), `booking_date` date, `guests` int, `message` text, `status`, `created_at`, `updated_at`.

`status` values: `pending` → `accepted` / `declined`, or `cancelled` by the traveler.

## Business rules
- `booking_date` cannot be in the past.
- `guests` between 1 and 20.
- Traveler can only **cancel** their own booking, and only while it's `pending` or `accepted`.
- Traveler can never set `accepted` / `declined`.

## Repository: `lib/data/booking_repository.dart`
- `requestBooking(placeId, date, guests, message)`
- `cancelBooking(bookingId)`
- `fetchMyBookings()`

## Done when
- A traveler can't accept their own request (test it).
EOF

# ---------------------------------------------------------------- 6
new_issue "[API 6] Real Popular and Near you" "api,hard,traveler" <<'EOF'
## Goal
Replace Home's "first half / second half" split with real data.

## Database
- View `popular_places`: places ordered by (number of saves + number of reviews), approved places only.
- SQL function `nearby_places(lat, lng, max_km)`: places sorted by distance (Haversine formula on `latitude` / `longitude`).

## Repository: add to `lib/data/places_repository.dart`
- `fetchPopular({limit = 10})`
- `fetchNearby(lat, lng, {maxKm = 50})`

## Done when
- Home's two rows come from these functions.
EOF

# ---------------------------------------------------------------- 7
new_issue "[API 7] Account: change password and sign out" "api,beginner,traveler" <<'EOF'
## Goal
Settings screen actions (Figma: "settings", "update pwd").

## Business rules
- New password at least 8 characters (check in the app before sending).

## Repository: `lib/data/auth_repository.dart`
- `updatePassword(newPassword)`: uses `supabase.auth.updateUser`
- `signOut()`

## Done when
- After changing the password, logging out and in with the new one works.
EOF

# ---------------------------------------------------------------- 8
new_issue "[API 8] Host listings (add / edit / delete places)" "api,medium,host" <<'EOF'
**Needs:** #1, #2

## Goal
Hosts manage their own places (Figma: "My List", "new list").

## Database: add columns to `places`
- `host_id` uuid (references profiles)
- `price` numeric, `opening_hours` text
- `status` text, default `pending` (`pending` / `approved` / `rejected`)
- `reject_reason` text

## Business rules
- Travelers only see `approved` places.
- Hosts see and edit **only their own** places.
- A new or edited place goes back to `pending` (an admin must re-check it).
- Hosts can't set `status` themselves.
- Existing places: set `status = 'approved'` so the app keeps working.

## Repository: `lib/data/listing_repository.dart`
- `fetchMyListings()`, `createListing(...)`, `updateListing(...)`, `deleteListing(id)`

## Done when
- A host can't edit another host's place.
EOF

# ---------------------------------------------------------------- 9
new_issue "[API 9] Place photo upload" "api,medium,host" <<'EOF'
**Needs:** #8

## Goal
Hosts upload real photos instead of pasting URLs.

## Supabase Storage
- Bucket `place-photos`, public read.
- Upload path: `<host_id>/<random>.jpg`

## Business rules
- Only logged-in hosts can upload, and only into their own folder.
- Max 5 MB, jpg/png/webp only.

## Repository: add to `listing_repository.dart`
- `uploadPlacePhoto(file)` → returns the public URL to save in `place_photo_url`

## Done when
- Uploaded photo shows on the place card.
EOF

# ---------------------------------------------------------------- 10
new_issue "[API 10] Host booking inbox" "api,beginner,host" <<'EOF'
**Needs:** #5

## Goal
Hosts see and answer booking requests for their places.

## Business rules
- Host only sees bookings where `host_id` = them.
- Host can change `pending` → `accepted` or `declined`, nothing else.

## Repository: add to `booking_repository.dart`
- `fetchBookingsForMyPlaces()`
- `acceptBooking(id)`, `declineBooking(id)`

## Done when
- A host can't accept a booking for someone else's place.
EOF

# ---------------------------------------------------------------- 11
new_issue "[API 11] Host earnings summary (payout screen)" "api,medium,host" <<'EOF'
**Needs:** #5, #8

## Goal
Show hosts how much they earned (Figma: "payout"). **Totals only, no real money transfer.**

## Database
View `host_earnings`: per host, per month → number of accepted bookings, total = sum(price × guests).

## Repository: `lib/data/earnings_repository.dart`
- `fetchMyEarnings()`

## Done when
- Numbers match a manual count of accepted bookings.
EOF

# ---------------------------------------------------------------- 12
new_issue "[API 12] Admin: approve listings, manage hosts" "api,medium,admin" <<'EOF'
**Needs:** #2, #8

## Goal
Admin dashboard (Figma: "admin", "all listings", "all host").

## Business rules
- Only `is_admin()` can do any of this.
- Rejecting needs a reason.
- Suspending a host hides all their places from travelers.

## Repository: `lib/data/admin_repository.dart`
- `fetchAllListings({status})`, `approveListing(id)`, `rejectListing(id, reason)`
- `fetchAllHosts()`, `suspendUser(id)`, `unsuspendUser(id)`, `makeHost(userId)`

## Done when
- A normal user calling these gets an error.
EOF

# ---------------------------------------------------------------- 13
new_issue "[API 13] Admin: reported reviews" "api,beginner,admin" <<'EOF'
**Needs:** #2, #3

## Goal
Admin handles reported reviews (Figma: "reported review").

## Repository: add to `admin_repository.dart`
- `fetchReportedReviews()`: open reports with the review text
- `dismissReport(reportId)`
- `removeReview(reviewId)`: deletes the review, marks its reports `removed`

## Done when
- Only admins can call these.
EOF

# ---------------------------------------------------------------- 14
new_issue "[API 14] Move Gemini key into a Supabase Edge Function" "api,hard,security" <<'EOF'
## Goal
The Gemini API key is currently inside the app code (`lib/data/ai_service.dart`), so anyone with the code can steal it.

## Steps
1. Create a Supabase Edge Function `ai-recommend` that receives the user's request, loads places, calls Gemini, returns `{reply, place_ids}`.
2. Store the key as a Supabase secret (`supabase secrets set GEMINI_API_KEY=...`).
3. Change `AiService.recommend` to call the Edge Function.
4. Make a **new** Gemini key and delete the old one.

## Business rules
- Only logged-in users can call it.

## Done when
- The word `AQ.` (the old key) no longer appears anywhere in the repo.
EOF

# ---------------------------------------------------------------- 15
new_issue "[API 15] Delete account" "api,hard,security" <<'EOF'
**Needs:** #1

## Goal
Users can delete their account (Figma: "delete acc"). The app itself isn't allowed to delete login accounts, so this needs an Edge Function.

## Steps
- Edge Function `delete-account` using the service role key (server only).
- Deletes the user's login; their rows go too via `on delete cascade`.

## Business rules
- A user can only delete **themselves**.
- Ask for the password again in the app before calling it.

## Done when
- After deleting, the user can't log in and their saved places / trip / reviews are gone.
EOF

echo ""
echo "All 15 issues created: https://github.com/$REPO/issues"