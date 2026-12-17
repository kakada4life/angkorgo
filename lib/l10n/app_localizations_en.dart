// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navHome => 'Home';

  @override
  String get navSee => 'See';

  @override
  String get navEat => 'Eat';

  @override
  String get navDo => 'Do';

  @override
  String get navMyTrip => 'My trip';

  @override
  String get homeHeadline => 'Where shall we wander today?';

  @override
  String get homeProfileTooltip => 'Profile & settings';

  @override
  String get homeSearchHint => 'Search temples, food, things to do…';

  @override
  String get homeAiTitle => 'Not sure where to start?';

  @override
  String get homeAiSubtitle =>
      'Describe what you want and let AI find it for you';

  @override
  String get homeFeaturedBadge => 'Featured this week';

  @override
  String get homeFeaturedTitle => 'Sunrise over Angkor Wat';

  @override
  String get homeFeaturedSubtitle =>
      'Beat the crowds — the best light is before dawn.';

  @override
  String get homeFeaturedButton => 'Plan the visit';

  @override
  String get homePopular => 'Popular this week';

  @override
  String get homeNearYou => 'Near you';

  @override
  String get homeNoPlaces => 'No places yet.';

  @override
  String homeLoadError(Object error) {
    return 'Could not load places: $error';
  }

  @override
  String get accountSuspendedTitle => 'Account suspended';

  @override
  String get accountSuspendedBody =>
      'An admin has suspended your account. You can still browse, but you can\'t book, review, report or manage listings. If you think this is a mistake, please contact the AngkorGo team.';

  @override
  String accountSuspendedReason(Object reason) {
    return 'Reason: $reason';
  }

  @override
  String get settings => 'Settings';

  @override
  String get back => 'Back';

  @override
  String get account => 'Account';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get editProfileSubtitle => 'Name and phone';

  @override
  String get changePassword => 'Change password';

  @override
  String get hosting => 'Hosting';

  @override
  String get appearance => 'Appearance';

  @override
  String get theme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get about => 'About';

  @override
  String get aboutAngkorGo => 'About AngkorGo';

  @override
  String version(Object version) {
    return 'Version $version';
  }

  @override
  String get aboutLegalese =>
      'A Cambodia travel app made by a university team.';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutQuestion => 'Sign out?';

  @override
  String get stay => 'Stay';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String somethingWentWrong(Object error) {
    return 'Something went wrong: $error';
  }

  @override
  String get roleTraveler => 'Traveler';

  @override
  String get roleHost => 'Host';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get fullName => 'Full name';

  @override
  String get phone => 'Phone';

  @override
  String get phoneHint => 'Phone, e.g. +855 12 000 000';

  @override
  String get profileSaved => 'Profile saved.';

  @override
  String get newPassword => 'New password';

  @override
  String get repeatNewPassword => 'Repeat new password';

  @override
  String get passwordTooShort => 'Password needs at least 6 characters.';

  @override
  String get passwordsDontMatch => 'The two passwords are not the same.';

  @override
  String get passwordChanged => 'Password changed.';

  @override
  String get becomeHost => 'Become a host';

  @override
  String get becomeHostIntro =>
      'List your tours, food spots or activities on AngkorGo. An admin checks your application, usually within a few days.';

  @override
  String get becomeHostSubtitle => 'List your own tours, food or activities';

  @override
  String get businessName => 'Business name';

  @override
  String get contactEmail => 'Contact email';

  @override
  String get whatDoYouOffer => 'What do you offer? (optional)';

  @override
  String get sendApplication => 'Send application';

  @override
  String get fillBusinessFields =>
      'Please fill in business name, phone and email.';

  @override
  String get applicationSent => 'Application sent!';

  @override
  String get youreHost => 'You\'re a host';

  @override
  String get youreHostSubtitle =>
      'Manage listings on the web dashboard (open in Chrome)';

  @override
  String get applicationPending => 'Host application sent';

  @override
  String get applicationPendingSubtitle => 'Waiting for an admin to check it';

  @override
  String get notApproved => 'Not approved';

  @override
  String get tapToApplyAgain => 'Tap to apply again';

  @override
  String get profile => 'Profile';

  @override
  String get hostProfileHint =>
      'Travelers see your name on your listings and review replies.';

  @override
  String get nameOrBusiness => 'Name or business name';

  @override
  String emailLabel(Object email) {
    return 'Email: $email';
  }

  @override
  String get saveProfile => 'Save profile';

  @override
  String get updatePassword => 'Update password';

  @override
  String get passwordHelper => 'At least 6 characters.';

  @override
  String get passwordUpdated => 'Password updated.';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountHint =>
      'Permanently remove your account and all your listings.';

  @override
  String get deleteMyAccount => 'Delete my account';

  @override
  String get deleteAccountQuestion => 'Delete your account?';

  @override
  String get deleteAccountWarning =>
      'Your profile, all your listings, their photos, bookings and reviews will be deleted forever. This cannot be undone.';

  @override
  String get typeDeleteToConfirm => 'Type DELETE to confirm';

  @override
  String get deleteForever => 'Delete forever';

  @override
  String dashServerError(Object status) {
    return 'Server error ($status). Please try again.';
  }

  @override
  String get tryAgain => 'Try again';

  @override
  String get refresh => 'Refresh';

  @override
  String get seeAll => 'See all';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get dashCouldNotLoadPage => 'Couldn\'t load this page';

  @override
  String get reasonRequired => 'Reason (required)';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get statusLive => 'Live';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusDeclined => 'Declined';

  @override
  String get statusSuspended => 'Suspended';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusEarned => 'Earned';

  @override
  String get statusComingUp => 'Coming up';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String bookingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookings',
      one: '1 booking',
    );
    return '$_temp0';
  }

  @override
  String photoCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String reviewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return '$_temp0';
  }

  @override
  String get moodCity => 'City';

  @override
  String get moodMountain => 'Mountain';

  @override
  String get moodSea => 'Seaside';

  @override
  String get moodCountryside => 'Countryside';

  @override
  String get reasonFake => 'Fake or untrue';

  @override
  String get reasonOffensive => 'Offensive';

  @override
  String get reasonSpam => 'Spam';

  @override
  String get reasonScam => 'Scam';

  @override
  String get reasonUnsafe => 'Unsafe';

  @override
  String get reasonWrongInfo => 'Wrong information';

  @override
  String get reasonBadTreatment => 'Bad treatment by host';

  @override
  String get reasonOther => 'Other';

  @override
  String get hostDashboard => 'Host dashboard';

  @override
  String get hostMyListings => 'My listings';

  @override
  String get hostNewListing => 'New listing';

  @override
  String get hostEditListing => 'Edit listing';

  @override
  String get hostBookingRequests => 'Booking requests';

  @override
  String get hostReviews => 'Reviews';

  @override
  String get hostEarnings => 'Earnings';

  @override
  String get hostGoodMorning => 'Good morning';

  @override
  String get hostGoodAfternoon => 'Good afternoon';

  @override
  String get hostGoodEvening => 'Good evening';

  @override
  String get hostHomeSubtitle =>
      'Here\'s what\'s happening with your listings today.';

  @override
  String get hostCouldNotLoadDashboard => 'Couldn\'t load your dashboard';

  @override
  String get hostLiveListings => 'Live listings';

  @override
  String hostWaitingApproval(int count) {
    return '$count waiting for approval';
  }

  @override
  String get hostNewBookingRequests => 'New booking requests';

  @override
  String get hostAverageRating => 'Average rating';

  @override
  String get hostEstimatedEarnings => 'Estimated earnings';

  @override
  String get hostFromFinishedTrips => 'From finished trips';

  @override
  String get hostNoNewRequests => 'No new requests';

  @override
  String get hostAllCaughtUp => 'You\'re all caught up.';

  @override
  String get hostLatestReviews => 'Latest reviews';

  @override
  String get hostNoReviewsYet => 'No reviews yet';

  @override
  String get hostReviewsWillShow => 'Reviews from travelers will show here.';

  @override
  String get hostNeedsAttention => 'Needs your attention';

  @override
  String hostListingNotApproved(Object name) {
    return '“$name” was not approved';
  }

  @override
  String hostListingNotApprovedReason(Object name, Object reason) {
    return '“$name” was not approved: $reason';
  }

  @override
  String get hostFixAndResend => 'Fix and resend';

  @override
  String get hostBookingsSubtitle =>
      'Accept or decline. After you accept, contact the traveler by phone — payment happens directly between you.';

  @override
  String get hostFilterNew => 'New';

  @override
  String get hostFilterUpcoming => 'Upcoming';

  @override
  String get hostFilterPast => 'Past & closed';

  @override
  String get hostCouldNotLoadBookings => 'Couldn\'t load bookings';

  @override
  String get hostNoUpcomingBookings => 'No upcoming bookings';

  @override
  String get hostNothingHereYet => 'Nothing here yet';

  @override
  String get hostBookingAccepted =>
      'Booking accepted. Please contact the traveler.';

  @override
  String get hostDeclineQuestion => 'Decline this request?';

  @override
  String get hostDeclineReasonLabel => 'Reason (the traveler will see this)';

  @override
  String get hostDeclineReasonHint => 'e.g. Fully booked that day';

  @override
  String get hostDecline => 'Decline';

  @override
  String get hostAccept => 'Accept';

  @override
  String get hostRequestDeclined => 'Request declined.';

  @override
  String get hostListingFallback => 'Listing';

  @override
  String hostYourReason(Object reason) {
    return 'Your reason: $reason';
  }

  @override
  String hostDeleteListingQuestion(Object name) {
    return 'Delete “$name”?';
  }

  @override
  String get hostDeleteListingWarning =>
      'This removes the listing, its photos, bookings and reviews. It cannot be undone.';

  @override
  String get hostKeepIt => 'Keep it';

  @override
  String get hostListingDeleted => 'Listing deleted.';

  @override
  String get hostListingsSubtitle =>
      'New and edited listings are checked by an admin before travelers can see them.';

  @override
  String get hostCouldNotLoadListings => 'Couldn\'t load your listings';

  @override
  String get hostNoListingsYet => 'No listings yet';

  @override
  String get hostNoListingsYetMessage =>
      'Add your first tour, restaurant or activity. It goes live once an admin approves it.';

  @override
  String get hostCreateListing => 'Create a listing';

  @override
  String get hostNoListingsMatch => 'No listings match';

  @override
  String hostFilterAll(int count) {
    return 'All ($count)';
  }

  @override
  String hostFilterLive(int count) {
    return 'Live ($count)';
  }

  @override
  String hostFilterPending(int count) {
    return 'Pending ($count)';
  }

  @override
  String hostFilterRejected(int count) {
    return 'Rejected ($count)';
  }

  @override
  String hostFilterSuspended(int count) {
    return 'Suspended ($count)';
  }

  @override
  String get hostSearchListings => 'Search my listings';

  @override
  String get hostNoPrice => 'No price';

  @override
  String hostPerPerson(Object price) {
    return '$price / person';
  }

  @override
  String get hostBookable => 'Bookable';

  @override
  String get hostNotBookable => 'Not bookable';

  @override
  String hostAdminNote(Object reason) {
    return 'Admin: $reason';
  }

  @override
  String get hostEarningsSubtitle => 'An estimate from your finished trips.';

  @override
  String get hostCouldNotLoadEarnings => 'Couldn\'t load earnings';

  @override
  String get hostEarnedSoFar => 'Earned so far';

  @override
  String hostFinishedTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count finished trips',
      one: '1 finished trip',
    );
    return '$_temp0';
  }

  @override
  String get hostComingUp => 'Coming up';

  @override
  String hostAcceptedNotFinished(int count) {
    return '$count accepted, not finished yet';
  }

  @override
  String get hostThisMonth => 'This month';

  @override
  String get hostGuestsHosted => 'Guests hosted';

  @override
  String get hostLast6Months => 'Last 6 months';

  @override
  String get hostByListing => 'By listing';

  @override
  String get hostNoFinishedTrips => 'No finished trips yet';

  @override
  String get hostNoFinishedTripsMessage =>
      'Earnings show here once a trip is finished.';

  @override
  String get hostMoneyPerBooking => 'Money per booking';

  @override
  String get hostNoAcceptedBookings => 'No accepted bookings yet';

  @override
  String get hostNoAcceptedBookingsMessage =>
      'Accept a booking request and it shows up here.';

  @override
  String get hostNoPriceSet => 'no price set';

  @override
  String hostNoPriceWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookings count',
      one: '1 booking counts',
    );
    return '$_temp0 as \$0 because the listing has no price. Open Listings → Edit and fill in \"Price per person\" (the listing goes back to admin review).';
  }

  @override
  String get hostPaymentInfo =>
      'Travelers pay you directly — AngkorGo does not handle money yet, so there are no payouts and we never ask for bank details. In-app payouts are planned for version 2.';

  @override
  String get hostReviewsSubtitle =>
      'Thank travelers and answer questions — replies are public.';

  @override
  String get hostCouldNotLoadReviews => 'Couldn\'t load reviews';

  @override
  String get hostNoReviewsYetMessage =>
      'When travelers review your listings, they show here.';

  @override
  String hostNeedsReply(int count) {
    return 'Needs a reply ($count)';
  }

  @override
  String get hostNoReviewsMatch => 'No reviews match these filters';

  @override
  String hostVerifiedCount(int count) {
    return '$count verified';
  }

  @override
  String get hostReplyRemoved => 'Reply removed.';

  @override
  String get hostReplyPosted => 'Reply posted.';

  @override
  String get hostReportReview => 'Report this review';

  @override
  String get hostReportReviewInfo =>
      'An admin will check it. If the report is upheld, the review is removed. Hosts can have 3 open reports at a time.';

  @override
  String get reason => 'Reason';

  @override
  String get hostExplainWrong => 'Explain what is wrong';

  @override
  String get hostAtLeast20 => 'At least 20 characters.';

  @override
  String get hostSendReport => 'Send report';

  @override
  String get hostReportSent => 'Report sent to the admin.';

  @override
  String get hostVerifiedVisit => '✓ Verified visit';

  @override
  String get hostYourReply => 'Your reply';

  @override
  String get hostYourPublicReply => 'Your public reply';

  @override
  String get hostReplyHint => 'Thank you for visiting…';

  @override
  String get hostPostReply => 'Post reply';

  @override
  String get hostRemoveReply => 'Remove reply';

  @override
  String get hostReply => 'Reply';

  @override
  String get hostEditReply => 'Edit reply';

  @override
  String get hostReport => 'Report';

  @override
  String hostBadFileType(Object file) {
    return '$file: use JPG, PNG or WEBP.';
  }

  @override
  String hostFileTooBig(Object file) {
    return '$file is bigger than 5 MB.';
  }

  @override
  String get hostNeedName => 'Please give your listing a name.';

  @override
  String get hostPriceNumber => 'Price must be a number, e.g. 18 or 12.50';

  @override
  String get hostPriceRequired =>
      'Please set a price per person. It is required when travelers can book this listing.';

  @override
  String get hostMaxPeopleRange => 'Max people must be between 1 and 100.';

  @override
  String get hostLatLngError =>
      'Enter both latitude and longitude as numbers (or leave both empty).';

  @override
  String get hostSavedNeedsReview =>
      'Saved. Changes to the main details are checked by an admin first.';

  @override
  String get hostSentForApproval => 'Listing sent for approval!';

  @override
  String hostStatusLine(Object status) {
    return 'Status: $status';
  }

  @override
  String get hostNewListingSubtitle =>
      'Tell travelers what makes your place special.';

  @override
  String get hostSaveChanges => 'Save changes';

  @override
  String get hostSendForApproval => 'Send for approval';

  @override
  String get hostLiveEditNote =>
      'This listing is live. Changing the name, description, photo, category, mood or price hides it until an admin approves it again. Hours, contact, booking and location update right away.';

  @override
  String get hostBasics => 'Basics';

  @override
  String get hostListingName => 'Listing name';

  @override
  String get hostListingNameHint => 'e.g. Tonle Sap Sunset Cruise';

  @override
  String get hostCategory => 'Category';

  @override
  String get hostCatSee => 'See — sights & landmarks';

  @override
  String get hostCatEat => 'Eat — food & drink';

  @override
  String get hostCatDo => 'Do — tours & activities';

  @override
  String get hostMood => 'Mood';

  @override
  String get hostNoMood => 'No mood';

  @override
  String get hostDescription => 'Description';

  @override
  String get hostDescriptionHint =>
      'What will travelers see, eat or do? What should they bring?';

  @override
  String get hostPriceAndBooking => 'Price & booking';

  @override
  String get hostPriceLabel => 'Price per person (USD)';

  @override
  String get hostPriceRequiredHelper => 'Required when travelers can book.';

  @override
  String get hostLeaveEmptyIfFree => 'Leave empty if free.';

  @override
  String get hostOpeningHours => 'Opening hours';

  @override
  String get hostOpeningHoursHint => 'e.g. Daily 3–7 pm';

  @override
  String get hostCanBook => 'Travelers can send booking requests';

  @override
  String get hostCanBookSubtitle =>
      'You accept or decline each request. No payment in the app.';

  @override
  String get hostMaxPeople => 'Max people per booking';

  @override
  String get hostContactLocation => 'Contact & location';

  @override
  String get hostContactPhone => 'Contact phone';

  @override
  String get hostLatitude => 'Latitude';

  @override
  String get hostLongitude => 'Longitude';

  @override
  String get hostMapsTip =>
      'Tip: in Google Maps, right-click your place and click the numbers to copy them.';

  @override
  String get hostPhotos => 'Photos';

  @override
  String get hostAdd => 'Add';

  @override
  String get hostClickToAddPhotos => 'Click to add photos';

  @override
  String get hostPhotoRules => 'JPG, PNG or WEBP · max 5 MB each';

  @override
  String get hostNewPhoto => 'New';

  @override
  String get hostPreview => 'Preview';

  @override
  String get hostWhatNext =>
      'What happens next: an admin checks your listing, usually within a day. You will see it as “Live” in My listings once approved.';

  @override
  String get hostPreviewName => 'Your listing name';

  @override
  String get hostPreviewDesc => 'Your description will show here.';

  @override
  String hostFromPrice(Object price) {
    return 'From $price / person';
  }

  @override
  String get adminConsole => 'Admin console';

  @override
  String get adminOverview => 'Overview';

  @override
  String get adminHosts => 'Hosts';

  @override
  String get adminAllListings => 'All listings';

  @override
  String get adminReports => 'Reports';

  @override
  String get adminUsers => 'Users';

  @override
  String get adminActionLog => 'Action log';

  @override
  String get adminOverviewSubtitle => 'Keep AngkorGo safe and up to date.';

  @override
  String get adminHostApplications => 'Host applications';

  @override
  String get adminWaitingDecision => 'waiting for a decision';

  @override
  String get adminListingsToReview => 'Listings to review';

  @override
  String get adminNewOrEdited => 'new or edited';

  @override
  String get adminOpenReports => 'Open reports';

  @override
  String get adminReviewsAndPlaces => 'reviews and places';

  @override
  String adminUserCounts(int travelers, int hosts) {
    return '$travelers travelers · $hosts hosts';
  }

  @override
  String adminSuspendedCount(int count) {
    return '$count suspended';
  }

  @override
  String get adminToDo => 'To do';

  @override
  String get adminAllClear => 'All clear!';

  @override
  String get adminNothingWaiting => 'Nothing is waiting for a decision.';

  @override
  String adminTodoHostApplication(Object name) {
    return 'Host application: $name';
  }

  @override
  String adminApplied(Object date) {
    return 'Applied $date';
  }

  @override
  String adminTodoListing(Object name) {
    return 'Listing: $name';
  }

  @override
  String adminByHost(Object name) {
    return 'by $name';
  }

  @override
  String get adminUnknownHost => 'unknown host';

  @override
  String adminTodoReport(Object type, Object reason) {
    return 'Report on a $type: $reason';
  }

  @override
  String adminFromUser(Object name) {
    return 'from $name';
  }

  @override
  String get adminAUser => 'a user';

  @override
  String get adminTargetReview => 'review';

  @override
  String get adminTargetPlace => 'listing';

  @override
  String get adminTargetHostApplication => 'host application';

  @override
  String get adminTargetUser => 'user';

  @override
  String get adminRecentDecisions => 'Recent decisions';

  @override
  String get adminFullLog => 'Full log';

  @override
  String get adminNoDecisions => 'No decisions yet';

  @override
  String get adminDefaultName => 'Admin';

  @override
  String get adminDefaultUser => 'User';

  @override
  String get actionApproveHost => 'Approved host';

  @override
  String get actionRejectHost => 'Rejected host';

  @override
  String get actionSuspendUser => 'Suspended user';

  @override
  String get actionUnsuspendUser => 'Restored user';

  @override
  String get actionUpholdReport => 'Upheld report';

  @override
  String get actionRejectReport => 'Rejected report';

  @override
  String get actionPlaceApproved => 'Approved listing';

  @override
  String get actionPlaceRejected => 'Rejected listing';

  @override
  String get actionPlaceSuspended => 'Suspended listing';

  @override
  String get actionPlacePending => 'Listing back to review';

  @override
  String get adminHostsSubtitle =>
      'Travelers apply to become hosts. Approving one lets them create listings.';

  @override
  String get adminTabWaiting => 'Waiting';

  @override
  String get adminTabApproved => 'Approved';

  @override
  String get adminTabRejected => 'Rejected';

  @override
  String get adminTabAllHosts => 'All hosts';

  @override
  String get adminNoApplications => 'No applications waiting';

  @override
  String get adminNoHosts => 'No hosts yet';

  @override
  String adminRejectQuestion(Object name) {
    return 'Reject $name?';
  }

  @override
  String get adminRejectApplicationMessage =>
      'The applicant will see this reason and can apply again.';

  @override
  String get adminRejectApplicationHint =>
      'e.g. Please add a real phone number';

  @override
  String get adminReject => 'Reject';

  @override
  String get adminApprove => 'Approve';

  @override
  String get adminApproveNow => 'Approve now';

  @override
  String get adminSuspend => 'Suspend';

  @override
  String get adminRestore => 'Restore';

  @override
  String adminNowHost(Object name) {
    return '$name is now a host.';
  }

  @override
  String get adminApplicationRejected => 'Application rejected.';

  @override
  String adminSuspendQuestion(Object name) {
    return 'Suspend $name?';
  }

  @override
  String get adminThisHost => 'this host';

  @override
  String get adminThisUser => 'this user';

  @override
  String get adminSuspendHostMessage =>
      'Their listings are hidden from travelers and they can no longer book, review or report.';

  @override
  String get adminHostRestored => 'Host restored.';

  @override
  String get adminHostSuspended => 'Host suspended.';

  @override
  String adminJoined(Object date) {
    return 'Joined $date';
  }

  @override
  String adminApplicant(Object name) {
    return 'Applicant: $name';
  }

  @override
  String get adminUnknown => 'unknown';

  @override
  String get adminSuspendedTag => '(suspended)';

  @override
  String adminReasonLine(Object reason) {
    return 'Reason: $reason';
  }

  @override
  String get adminListingsSubtitle =>
      'Check new and edited listings before travelers see them.';

  @override
  String get adminTabToReview => 'To review';

  @override
  String get adminSearchNameOrHost => 'Search name or host';

  @override
  String get adminNothingToReview => 'Nothing to review';

  @override
  String get adminNiceWork => 'Nice work!';

  @override
  String get adminNoListingsHere => 'No listings here';

  @override
  String get adminRejectListingMessage =>
      'The host sees this reason and can fix the listing.';

  @override
  String get adminSuspendListingMessage =>
      'The listing is hidden from travelers right away.';

  @override
  String get adminRejectListingHint =>
      'e.g. Photos are blurry, please add clearer ones';

  @override
  String get adminSuspendListingHint => 'e.g. Several reports of unsafe boats';

  @override
  String adminListingLive(Object name) {
    return '“$name” is live.';
  }

  @override
  String get adminListingRejected => 'Listing rejected.';

  @override
  String get adminListingSuspended => 'Listing suspended.';

  @override
  String adminHostLine(Object name) {
    return 'Host: $name';
  }

  @override
  String get adminNone => 'none';

  @override
  String adminBookableMax(int count) {
    return 'bookable (max $count)';
  }

  @override
  String get adminCheckMaps => 'Check on Google Maps';

  @override
  String adminLastReason(Object reason) {
    return 'Last reason: $reason';
  }

  @override
  String get adminNoPhotos => 'No photos';

  @override
  String get adminReportsSubtitle =>
      'Check what travelers and hosts flagged. Look at the reporter\'s track record before deciding.';

  @override
  String get adminTabOpen => 'Open';

  @override
  String get adminTabUpheld => 'Upheld';

  @override
  String get adminNoOpenReports => 'No open reports';

  @override
  String get adminCommunityGood => 'The community is behaving!';

  @override
  String get adminNothingHere => 'Nothing here';

  @override
  String get adminUpholdDeleteQuestion => 'Uphold and delete the review?';

  @override
  String get adminUpholdQuestion => 'Uphold this report?';

  @override
  String get adminRejectReportQuestion => 'Reject this report?';

  @override
  String get adminUpholdReviewMessage =>
      'The review is deleted and every other open report on it is closed.';

  @override
  String get adminUpholdPlaceMessage =>
      'After this, suspend the listing or its host if needed.';

  @override
  String get adminRejectReportMessage =>
      'Nothing changes for the reported content.';

  @override
  String get adminUphold => 'Uphold';

  @override
  String get adminUpholdDelete => 'Uphold & delete review';

  @override
  String get adminRejectReport => 'Reject report';

  @override
  String get adminReportUpheld => 'Report upheld.';

  @override
  String get adminReportRejected => 'Report rejected.';

  @override
  String get adminSuspendListingQuestion => 'Suspend this listing?';

  @override
  String get adminHiddenRightAway => 'It is hidden from travelers right away.';

  @override
  String adminOnTarget(Object type, Object date) {
    return 'on a $type · $date';
  }

  @override
  String adminReportedBy(Object name, Object role) {
    return 'Reported by $name ($role)';
  }

  @override
  String get adminLoadingTrackRecord => 'Loading track record…';

  @override
  String adminTrackRecord(int sent, int upheld, int rejected) {
    return '$sent reports sent · $upheld upheld · $rejected rejected';
  }

  @override
  String adminRightRate(int rate) {
    return '$rate% were right';
  }

  @override
  String adminNoteLine(Object note) {
    return 'Admin note: $note';
  }

  @override
  String get adminReviewGone => 'This review no longer exists (deleted).';

  @override
  String get adminListingGone => 'This listing no longer exists.';

  @override
  String adminOnPlace(Object name) {
    return 'on $name';
  }

  @override
  String get adminAListing => 'a listing';

  @override
  String get adminVerifiedVisitTag => 'verified visit';

  @override
  String get adminNoText => '(no text)';

  @override
  String get adminSuspendListing => 'Suspend listing';

  @override
  String get adminUsersSubtitle => 'Everyone with an AngkorGo account.';

  @override
  String get adminSearchNameOrPhone => 'Search name or phone';

  @override
  String get adminFilterAll => 'All';

  @override
  String get adminFilterTravelers => 'Travelers';

  @override
  String get adminFilterHosts => 'Hosts';

  @override
  String get adminFilterAdmins => 'Admins';

  @override
  String get adminSuspendedOnly => 'Suspended only';

  @override
  String get adminNoUsersMatch => 'No users match';

  @override
  String get adminSuspendUserMessage =>
      'They can no longer book, review or report. If they are a host, their listings are hidden.';

  @override
  String get adminUserRestored => 'User restored.';

  @override
  String get adminUserSuspended => 'User suspended.';

  @override
  String get adminNoName => 'No name';

  @override
  String adminYou(Object name) {
    return '$name (you)';
  }

  @override
  String get adminLogSubtitle =>
      'The last 200 admin decisions. Nothing here can be edited.';

  @override
  String get adminLogFilterReviewReports => 'Review reports';

  @override
  String get adminLogFilterListings => 'Listings';

  @override
  String get adminNoActions => 'No actions yet';

  @override
  String get thisPlace => 'This place';

  @override
  String get perPerson => '/ person';

  @override
  String get askTheHost => 'Ask the host';

  @override
  String errorWith(Object error) {
    return 'Error: $error';
  }

  @override
  String get noLocationYet => 'No location set for this place yet.';

  @override
  String get couldNotOpenMaps => 'Could not open Google Maps.';

  @override
  String get requestToBook => 'Request to book';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get removeBookmark => 'Remove bookmark';

  @override
  String get bookedThroughAngkorGo => 'Booked through AngkorGo';

  @override
  String get tripCancelQuestion => 'Cancel this request?';

  @override
  String get tripCancelRequest => 'Cancel request';

  @override
  String get tripRequestCancelled => 'Request cancelled.';

  @override
  String get tripNoHostPhone => 'The host hasn\'t added a phone number yet.';

  @override
  String get tripCouldNotOpenPhone => 'Could not open the phone app.';

  @override
  String get tripFinishQuestion => 'Finish this trip?';

  @override
  String get tripFinishThenReview => 'You can then write a review.';

  @override
  String get tripNotYet => 'Not yet';

  @override
  String get tripFinish => 'Finish trip';

  @override
  String get tripMyTrips => 'My trips';

  @override
  String get tripUpcoming => 'Upcoming';

  @override
  String get tripPast => 'Past';

  @override
  String get tripNoPast => 'No past trips yet.';

  @override
  String get tripNoUpcoming =>
      'No upcoming trips.\nOpen a place and tap \"Request to book\".';

  @override
  String tripToday(Object time) {
    return 'Today, $time';
  }

  @override
  String get tripWaitingHost => 'Waiting for host';

  @override
  String get tripConfirmed => 'Confirmed';

  @override
  String get tripPlaceFallback => 'Place';

  @override
  String tripHostSaid(Object reason) {
    return 'Host: $reason';
  }

  @override
  String get tripDirections => 'Directions';

  @override
  String get tripCallHost => 'Call host';

  @override
  String get tripWriteReview => 'Write a review';

  @override
  String get tripRequestSent => 'Request sent';

  @override
  String get tripHostReviewing => 'Host is reviewing';

  @override
  String get tripUsuallyReplies => 'Usually replies within a day';

  @override
  String get tripHostWillContact => 'The host will contact you';

  @override
  String placeCouldNotUpdate(Object error) {
    return 'Could not update: $error';
  }

  @override
  String get placeNoDescription => 'No description added yet.';

  @override
  String get placePrice => 'Price';

  @override
  String get placeToday => 'Today';

  @override
  String get placeDuration => 'Duration';

  @override
  String get placeAbout => 'About';

  @override
  String get placeHostedBy => 'Hosted by';

  @override
  String get placeReviews => 'Reviews';

  @override
  String get placeLocation => 'Location';

  @override
  String get placeReviewsSoon => 'All reviews are coming soon.';

  @override
  String placeSeeAllReviews(int count) {
    return 'See all $count reviews';
  }

  @override
  String placeReviewCountParen(int count) {
    return '($count reviews)';
  }

  @override
  String get placeReadReviews => 'Read reviews';

  @override
  String get placeShowLess => ' Show less';

  @override
  String get placeReadMore => 'Read more';

  @override
  String get placeVerified => 'Verified';

  @override
  String placeReplyFrom(Object name) {
    return 'Reply from $name';
  }

  @override
  String get placeFrom => 'From';

  @override
  String get placeNotBookable => 'Not bookable yet';

  @override
  String get bookNeedContact =>
      'Please add your name and phone so the host can reach you.';

  @override
  String get bookRequestSent =>
      'Request sent! The host will reply, usually within a day.';

  @override
  String bookCouldNotSend(Object error) {
    return 'Could not send request: $error';
  }

  @override
  String get bookSendRequest => 'Send request';

  @override
  String get bookPriceAskHost => 'Price: ask the host';

  @override
  String get bookPickDate => 'Pick a date';

  @override
  String get bookGuests => 'Guests';

  @override
  String get bookPeople => 'People';

  @override
  String get bookFewer => 'Fewer people';

  @override
  String get bookMore => 'More people';

  @override
  String get bookYourContact => 'Your contact';

  @override
  String get bookYourName => 'Your name';

  @override
  String get bookNoteForHost => 'Note for the host';

  @override
  String get bookNoPriceNote =>
      'This listing has no price yet. Agree on the price with the host by phone or email.';

  @override
  String bookPriceTimesPeople(Object price, Object people) {
    return '$price x $people';
  }

  @override
  String get bookServiceFee => 'Service fee';

  @override
  String get bookTotal => 'Total';

  @override
  String get bookNothingCharged =>
      'Nothing is charged now. The host has to accept first, usually within a day. You pay the host directly.';

  @override
  String get reviewTagFriendlyHost => 'Friendly host';

  @override
  String get reviewTagGoodValue => 'Good value';

  @override
  String get reviewTagViews => 'Beautiful views';

  @override
  String get reviewTagEasyToFind => 'Easy to find';

  @override
  String get reviewTagFood => 'Great food';

  @override
  String get reviewTagFamily => 'Family friendly';

  @override
  String get reviewRatingPoor => 'Poor';

  @override
  String get reviewRatingOkay => 'Okay';

  @override
  String get reviewRatingGood => 'Good';

  @override
  String get reviewRatingGreat => 'Great';

  @override
  String get reviewRatingAmazing => 'Amazing';

  @override
  String get reviewTapStars => 'Tap the stars to give a rating first.';

  @override
  String get reviewPosted => 'Thanks! Your review is posted.';

  @override
  String get reviewUpdated => 'Review updated.';

  @override
  String reviewCouldNotPost(Object error) {
    return 'Could not post review: $error';
  }

  @override
  String get reviewPost => 'Post review';

  @override
  String get reviewUpdate => 'Update review';

  @override
  String get reviewHowWasIt => 'How was it?';

  @override
  String get reviewWhatStoodOut => 'What stood out?';

  @override
  String get reviewTellOthers => 'Tell others about it';

  @override
  String get reviewHint => 'What should other travelers know?';

  @override
  String get reviewWrite => 'Write a review';

  @override
  String get reviewEdit => 'Edit your review';

  @override
  String reviewStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get reviewBadgeBefore => '✓ Your review will show a “';

  @override
  String get reviewBadgeAfter => '” badge. The host can reply publicly.';

  @override
  String get aiIdeaQuiet => 'Somewhere quiet with a nice view';

  @override
  String get aiIdeaStreetFood => 'Cheap street food at night';

  @override
  String get aiIdeaDayTrip => 'A day trip near Phnom Penh';

  @override
  String get aiIdeaBeach => 'Beach and islands';

  @override
  String get aiIdeaTemples => 'Temples at sunrise';

  @override
  String get aiError =>
      'Sorry, I couldn\'t reach the AI right now. Check your internet and try again.';

  @override
  String get aiAskAngkorGo => 'Ask AngkorGo';

  @override
  String get aiMoodPrompt => 'Tell me what you’re in the mood for';

  @override
  String get aiSend => 'Send';

  @override
  String get aiLooking => 'Looking through places for you…';

  @override
  String get aiNoMatch => 'No exact match yet — try describing it another way.';

  @override
  String get catHeadingSee => 'Top sights to see';

  @override
  String get catHeadingEat => 'Cambodia food scene';

  @override
  String get catHeadingDo => 'Must-do activities';

  @override
  String get catNoPlaces => 'No places here yet.';

  @override
  String catNoMatch(Object query) {
    return 'No match for \"$query\".';
  }

  @override
  String get catSearchHint => 'search...';

  @override
  String get catAll => 'All';

  @override
  String searchResultsFor(Object query) {
    return 'Results for \"$query\"';
  }

  @override
  String searchNoPlaces(Object query) {
    return 'No places match \"$query\".';
  }

  @override
  String get explore => 'Explore';

  @override
  String get authWebNote =>
      'An admin checks every host application, usually within a few days. You can log in here once it is approved. Travelers: please use the AngkorGo mobile app.';

  @override
  String get authHostNote =>
      'An admin checks every host application, usually within a few days. Until then you can use AngkorGo as a traveler.';

  @override
  String get authTravelerNote => 'Want to list your place? Choose Host above.';

  @override
  String get authEnterEmailPassword => 'Please enter your email and password.';

  @override
  String get authEnterBusiness => 'Please enter your business name and phone.';

  @override
  String get authCheckEmailHost =>
      'Check your email to confirm your account. Your host application was sent to the admin.';

  @override
  String get authCheckEmail => 'Check your email to confirm your account.';

  @override
  String get authHostApplicationSent =>
      'Host application sent. An admin will review it soon.';

  @override
  String get authSomethingWrong => 'Something went wrong. Try again.';

  @override
  String get authTypeEmailFirst =>
      'Type your email first, then tap \"Forgot password?\"';

  @override
  String authResetSent(Object email) {
    return 'Password reset email sent to $email';
  }

  @override
  String get authTagline => 'Discover Cambodia your way';

  @override
  String get authLogIn => 'Log in';

  @override
  String get authSignUp => 'Sign up';

  @override
  String get authSignUpAs => 'I want to sign up as';

  @override
  String get authYourName => 'Your name';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authCreateHostAccount => 'Create host account';

  @override
  String get authCreateAccount => 'Create account';

  @override
  String get authBrandTitle => 'Share Cambodia\nwith travelers.';

  @override
  String get authBrandSubtitle =>
      'One account for exploring, hosting and managing AngkorGo.';

  @override
  String get authBrandPoint1 => 'List your tours, food spots and activities';

  @override
  String get authBrandPoint2 => 'Accept booking requests in one place';

  @override
  String get authBrandPoint3 => 'Reply to reviews and grow your rating';

  @override
  String get authTravelerWebOnly =>
      'Traveler accounts can only sign in through the mobile app.';

  @override
  String get authHostPending =>
      'Your host application is waiting for admin approval. You can log in here once it is approved.';

  @override
  String get authHostRejected => 'Your host application was not approved.';

  @override
  String authHostRejectedReason(Object reason) {
    return 'Your host application was not approved: $reason';
  }
}
