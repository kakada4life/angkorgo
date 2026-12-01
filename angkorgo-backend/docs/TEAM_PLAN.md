# AngkorGo — who does what (v1)

## The big idea
The hard part (database, security, business rules) is **already done** in
`supabase/schema_v1.sql`. It was tested: a traveler can't make himself admin,
hosts can't approve their own places, the review and report limits work, and so on.

The `lib/data/*_repository.dart` files are the **only** code that talks to Supabase.
So the team's job is just: **build screens and call repository functions.**
That is normal Flutter work.

```
Screen (button) --> Repository function --> Supabase --> rules in the database
                                                  \--> error message -> show in a SnackBar
```

If the database says no (e.g. "You can write at most 5 reviews per day"),
the function throws. Catch it and show the message:

```dart
try {
  await ReviewsRepository.add(placeId: id, rating: 5, comment: text);
} on PostgrestException catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
}
```

## One app, three faces
A single Flutter project. After login, `AuthGate` reads `ProfileRepository.me().role`:

| role | opens | runs on |
|---|---|---|
| traveler | the current phone app (AppShell) | phone |
| host | HostShell (dashboard) | Chrome: `flutter run -d chrome` |
| admin | AdminShell (dashboard) | Chrome |

## Team
- **PM** (you): run the SQL, merge PRs, test every week, demo.
- **Strong A**: login routing + Host dashboard lead.
- **Strong B**: Popular/Near you + AI key move + Admin dashboard lead.
- **Beginners B1–B4**: one traveler screen each, then help a dashboard.

## Phases

| Week | Who | Task |
|---|---|---|
| 1 | PM | Run `schema_v1.sql` in Supabase, make yourself admin, push these files |
| 1 | Strong A | AuthGate: route by role (traveler / host / admin) |
| 1 | B1–B4 | Read `docs/HOW_TO_ADD_AN_API.md`, run the app, add Reviews to place detail |
| 2–3 | B1 | Reviews: edit my review, Verified badge, host reply text, Report button |
| 2–3 | B2 | My Trip screen + bottom nav "My trip" (TripRepository) |
| 2–3 | B3 | Book button + booking sheet (date, people, message) + My bookings list |
| 2–3 | B4 | Settings: edit profile, change password, sign out, Apply as host |
| 2–3 | Strong B | Popular (place_stats) + Near you (nearby_places) + Gemini key → Edge Function |
| 3–5 | Strong A + B3 + B4 | Host web: My listings, New listing + photos, Booking inbox, Reviews + reply + report, Earnings, Settings |
| 4–6 | Strong B + B1 + B2 | Admin web: Host applications, Pending places, Reports (with reporter stats), Users (suspend), Action log |
| 7 | Everyone | Test script, fix bugs, demo rehearsal |

## Rules for everyone
1. Never call `Supabase.instance.client` in a screen. Use a repository.
2. One branch per issue: `git checkout -b b2-my-trip`, then open a Pull Request.
3. Always show database error messages to the user (they are written to be readable).
4. Never put an API key in code.
5. Need a new query? Ask the PM / Strong devs to add a repository function.
