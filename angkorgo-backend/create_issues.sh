#!/usr/bin/env bash
# Creates the AngkorGo v1 task list on GitHub. Run once:  bash create_issues.sh
# Needs: gh auth login. Delete this file after running (don't commit it).
set -e
R=kakada4life/angkorgo

for l in "phase-1:0e8a16" "traveler:1d76db" "host-web:d93f0b" "admin-web:5319e7" \
         "beginner:c2e0c6" "strong:b60205" "security:000000"; do
  gh label create "${l%%:*}" --color "${l##*:}" --repo $R --force >/dev/null
done

issue() { # title, labels, body(stdin)
  gh issue create --repo $R --title "$1" --label "$2" --body-file - >/dev/null && echo "✓ $1"
}

issue "[PM] Run schema_v1.sql and make yourself admin" "phase-1" <<'EOF'
1. Supabase → SQL Editor → paste `supabase/schema_v1.sql` → Run.
2. Run the "make yourself admin" line at the top of the file with your email.
3. Push `lib/models`, `lib/data`, `docs` to main.
Done when: Table Editor shows profiles, bookings, reviews, reports, etc.
EOF

issue "[Strong A] AuthGate routes by role" "phase-1,strong" <<'EOF'
After login call `ProfileRepository.me()`.
- traveler → AppShell (phone app)
- host → HostShell (new, empty scaffold with a side menu)
- admin → AdminShell (new, empty scaffold with a side menu)
- suspended → a page "Your account is suspended" + sign out
Figma: logIn 99:23, logIn_host 347:106, logIn_admin 347:118
EOF

issue "[B1] Reviews: Verified badge, edit, host reply, report" "traveler,beginner" <<'EOF'
File: `lib/widgets/reviews_section.dart`. Functions: `ReviewsRepository.fetchForPlace/add/edit/delete/myReview`,
`ReportsRepository.reportReview` (+ `reportReasons` for the dropdown).
- Show a "Verified visit" chip when `review.verified`.
- Show `hostReply` under the review (indented).
- If I already reviewed: button says "Edit my review".
- "Report" in the review's ⋮ menu → sheet with reason dropdown + details.
- Catch `PostgrestException` and show `e.message` in a SnackBar.
Figma: rewiews 279:271
EOF

issue "[B2] My Trip screen + bottom nav" "traveler,beginner" <<'EOF'
Functions: `TripRepository.fetch/add/remove`.
- Bottom nav: replace "Saved" with "My trip" (keep bookmarks inside it as a tab).
- List of trip items with date + note, swipe to remove.
- On place detail: "Add to my trip" button with a date picker.
Figma: my trip 279:103
EOF

issue "[B3] Booking request + My bookings" "traveler,beginner" <<'EOF'
Functions: `BookingsRepository.request/mine/cancel`, `Booking.canCancel`.
- Place detail: show "Request booking" only if the place's `bookable` is true.
- Sheet: date picker (today or later), people stepper (1..max_people), message.
- My bookings list with status chip (pending/accepted/declined/cancelled) and decline reason.
- Cancel button when `canCancel`.
- After sending: tell the user "The host will contact you" and show the place's contact phone/email.
Figma: request book 273:102
EOF

issue "[B4] Settings: profile, password, sign out, apply as host" "traveler,beginner" <<'EOF'
Functions: `ProfileRepository.me/update/changePassword/signOut/applyAsHost/myApplication`.
- Edit name + phone.
- Change password (min 8 chars, type twice).
- "Become a host" form → shows the application status after sending (pending / rejected + reason).
Figma: settings 87:20
EOF

issue "[Strong B] Popular + Near you on Home" "traveler,strong" <<'EOF'
- Popular: query view `place_stats` ordered by `bookmark_count` / `avg_rating`, join to places. Add `PlacesRepository.popular()`.
- Near you: `supabase.rpc('nearby_places', params: {'lat':..,'lng':..,'max_km':50})` → `PlacesRepository.nearby()`.
  Use the `geolocator` package; if location is denied, fall back to Siem Reap (13.36, 103.86).
- Show the average rating on place cards.
EOF

issue "[Strong B] Move Gemini key to an Edge Function" "security,strong" <<'EOF'
The key is hardcoded in `lib/data/ai_service.dart`. Anyone with the app can steal it.
1. Create a NEW key in Google AI Studio, delete the old one.
2. `supabase functions new ai-recommend`, read the key from `Deno.env.get('GEMINI_API_KEY')`.
3. `supabase secrets set GEMINI_API_KEY=...` then `supabase functions deploy ai-recommend`.
4. App calls `supabase.functions.invoke('ai-recommend', body: {...})`. Remove the key from Dart.
EOF

issue "[Host web] My listings + New/Edit listing + photos" "host-web,strong" <<'EOF'
Functions: `HostRepository.myPlaces/addPlace/updatePlace/deletePlace/uploadPhoto/deletePhoto`.
- Table of my places with status chip; show `reject_reason` when rejected.
- Form: name, category, mood, description, price, opening hours, contact phone/email,
  bookable + max people, location (tap on flutter_map), photos (file_picker, ≤5 MB).
- Note in the UI: "Edits go back to admin review".
Figma: My List 227:256, new list 242:755
EOF

issue "[Host web] Booking inbox" "host-web,beginner" <<'EOF'
Functions: `BookingsRepository.forMyPlaces(status: 'pending')`, `accept`, `decline`.
Tabs: Pending / Accepted / Past. Decline asks for a reason.
Figma: home-host 150:41
EOF

issue "[Host web] Reviews, reply, report" "host-web,beginner" <<'EOF'
Functions: `ReviewsRepository.forMyPlaces/reply`, `ReportsRepository.reportReview`.
- Reply box under each review (one reply, can edit).
- Report: explanation must be 20+ characters; max 3 open reports (show the DB message).
Figma: Review 242:586
EOF

issue "[Host web] Earnings + Settings" "host-web,beginner" <<'EOF'
- Earnings: `HostRepository.estimatedEarnings()` + list of accepted bookings. Label: "Estimate — payments are in version 2".
- Settings: reuse ProfileRepository (profile, password, sign out).
Figma: payout 242:587, Setting 242:588, update pwd 242:853
EOF

issue "[Admin web] Host applications + pending places" "admin-web,strong" <<'EOF'
Functions: `AdminRepository.hostApplications/decideHostApplication`, `places/setPlaceStatus`.
- Approve / Reject (reason required) for both.
- Place preview with photos and map before approving.
Figma: admin 259:338, all listings 347:428
EOF

issue "[Admin web] Reports" "admin-web,beginner" <<'EOF'
Functions: `AdminRepository.openReports/review/decideReport/reporterStats`.
- Show the reported review or place, the reason and details.
- Show reporter stats (sent / upheld / rejected). Warn when many rejected.
- Uphold (review gets deleted) or Reject, with a note.
Figma: reported review 347:753
EOF

issue "[Admin web] Users + action log + settings" "admin-web,beginner" <<'EOF'
Functions: `AdminRepository.users/setSuspended/actionLog`.
- Hosts and travelers lists, Suspend / Unsuspend with reason.
- Action log page (who did what, when).
Figma: all host 347:630, setting_admin 431:265
EOF

issue "[Everyone] Week 7 test + demo" "phase-1" <<'EOF'
Test with 3 accounts (traveler, host, admin):
traveler applies as host → admin approves → host adds place → admin approves →
traveler books → host accepts → traveler reviews (Verified) → host replies →
host reports a review → admin rejects the report → admin suspends a user.
EOF

echo "All issues created."
