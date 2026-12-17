import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_km.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('km'),
    Locale('zh'),
  ];

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSee.
  ///
  /// In en, this message translates to:
  /// **'See'**
  String get navSee;

  /// No description provided for @navEat.
  ///
  /// In en, this message translates to:
  /// **'Eat'**
  String get navEat;

  /// No description provided for @navDo.
  ///
  /// In en, this message translates to:
  /// **'Do'**
  String get navDo;

  /// No description provided for @navMyTrip.
  ///
  /// In en, this message translates to:
  /// **'My trip'**
  String get navMyTrip;

  /// No description provided for @homeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Where shall we wander today?'**
  String get homeHeadline;

  /// No description provided for @homeProfileTooltip.
  ///
  /// In en, this message translates to:
  /// **'Profile & settings'**
  String get homeProfileTooltip;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search temples, food, things to do…'**
  String get homeSearchHint;

  /// No description provided for @homeAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Not sure where to start?'**
  String get homeAiTitle;

  /// No description provided for @homeAiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Describe what you want and let AI find it for you'**
  String get homeAiSubtitle;

  /// No description provided for @homeFeaturedBadge.
  ///
  /// In en, this message translates to:
  /// **'Featured this week'**
  String get homeFeaturedBadge;

  /// No description provided for @homeFeaturedTitle.
  ///
  /// In en, this message translates to:
  /// **'Sunrise over Angkor Wat'**
  String get homeFeaturedTitle;

  /// No description provided for @homeFeaturedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Beat the crowds — the best light is before dawn.'**
  String get homeFeaturedSubtitle;

  /// No description provided for @homeFeaturedButton.
  ///
  /// In en, this message translates to:
  /// **'Plan the visit'**
  String get homeFeaturedButton;

  /// No description provided for @homePopular.
  ///
  /// In en, this message translates to:
  /// **'Popular this week'**
  String get homePopular;

  /// No description provided for @homeNearYou.
  ///
  /// In en, this message translates to:
  /// **'Near you'**
  String get homeNearYou;

  /// No description provided for @homeNoPlaces.
  ///
  /// In en, this message translates to:
  /// **'No places yet.'**
  String get homeNoPlaces;

  /// No description provided for @homeLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load places: {error}'**
  String homeLoadError(Object error);

  /// No description provided for @accountSuspendedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account suspended'**
  String get accountSuspendedTitle;

  /// No description provided for @accountSuspendedBody.
  ///
  /// In en, this message translates to:
  /// **'An admin has suspended your account. You can still browse, but you can\'t book, review, report or manage listings. If you think this is a mistake, please contact the AngkorGo team.'**
  String get accountSuspendedBody;

  /// No description provided for @accountSuspendedReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String accountSuspendedReason(Object reason);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @editProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Name and phone'**
  String get editProfileSubtitle;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @hosting.
  ///
  /// In en, this message translates to:
  /// **'Hosting'**
  String get hosting;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutAngkorGo.
  ///
  /// In en, this message translates to:
  /// **'About AngkorGo'**
  String get aboutAngkorGo;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(Object version);

  /// No description provided for @aboutLegalese.
  ///
  /// In en, this message translates to:
  /// **'A Cambodia travel app made by a university team.'**
  String get aboutLegalese;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutQuestion.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutQuestion;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get stay;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong: {error}'**
  String somethingWentWrong(Object error);

  /// No description provided for @roleTraveler.
  ///
  /// In en, this message translates to:
  /// **'Traveler'**
  String get roleTraveler;

  /// No description provided for @roleHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get roleHost;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'Phone, e.g. +855 12 000 000'**
  String get phoneHint;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get profileSaved;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @repeatNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Repeat new password'**
  String get repeatNewPassword;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password needs at least 6 characters.'**
  String get passwordTooShort;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In en, this message translates to:
  /// **'The two passwords are not the same.'**
  String get passwordsDontMatch;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed.'**
  String get passwordChanged;

  /// No description provided for @becomeHost.
  ///
  /// In en, this message translates to:
  /// **'Become a host'**
  String get becomeHost;

  /// No description provided for @becomeHostIntro.
  ///
  /// In en, this message translates to:
  /// **'List your tours, food spots or activities on AngkorGo. An admin checks your application, usually within a few days.'**
  String get becomeHostIntro;

  /// No description provided for @becomeHostSubtitle.
  ///
  /// In en, this message translates to:
  /// **'List your own tours, food or activities'**
  String get becomeHostSubtitle;

  /// No description provided for @businessName.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get businessName;

  /// No description provided for @contactEmail.
  ///
  /// In en, this message translates to:
  /// **'Contact email'**
  String get contactEmail;

  /// No description provided for @whatDoYouOffer.
  ///
  /// In en, this message translates to:
  /// **'What do you offer? (optional)'**
  String get whatDoYouOffer;

  /// No description provided for @sendApplication.
  ///
  /// In en, this message translates to:
  /// **'Send application'**
  String get sendApplication;

  /// No description provided for @fillBusinessFields.
  ///
  /// In en, this message translates to:
  /// **'Please fill in business name, phone and email.'**
  String get fillBusinessFields;

  /// No description provided for @applicationSent.
  ///
  /// In en, this message translates to:
  /// **'Application sent!'**
  String get applicationSent;

  /// No description provided for @youreHost.
  ///
  /// In en, this message translates to:
  /// **'You\'re a host'**
  String get youreHost;

  /// No description provided for @youreHostSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage listings on the web dashboard (open in Chrome)'**
  String get youreHostSubtitle;

  /// No description provided for @applicationPending.
  ///
  /// In en, this message translates to:
  /// **'Host application sent'**
  String get applicationPending;

  /// No description provided for @applicationPendingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Waiting for an admin to check it'**
  String get applicationPendingSubtitle;

  /// No description provided for @notApproved.
  ///
  /// In en, this message translates to:
  /// **'Not approved'**
  String get notApproved;

  /// No description provided for @tapToApplyAgain.
  ///
  /// In en, this message translates to:
  /// **'Tap to apply again'**
  String get tapToApplyAgain;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @hostProfileHint.
  ///
  /// In en, this message translates to:
  /// **'Travelers see your name on your listings and review replies.'**
  String get hostProfileHint;

  /// No description provided for @nameOrBusiness.
  ///
  /// In en, this message translates to:
  /// **'Name or business name'**
  String get nameOrBusiness;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email: {email}'**
  String emailLabel(Object email);

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get saveProfile;

  /// No description provided for @updatePassword.
  ///
  /// In en, this message translates to:
  /// **'Update password'**
  String get updatePassword;

  /// No description provided for @passwordHelper.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters.'**
  String get passwordHelper;

  /// No description provided for @passwordUpdated.
  ///
  /// In en, this message translates to:
  /// **'Password updated.'**
  String get passwordUpdated;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountHint.
  ///
  /// In en, this message translates to:
  /// **'Permanently remove your account and all your listings.'**
  String get deleteAccountHint;

  /// No description provided for @deleteMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteMyAccount;

  /// No description provided for @deleteAccountQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountQuestion;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'Your profile, all your listings, their photos, bookings and reviews will be deleted forever. This cannot be undone.'**
  String get deleteAccountWarning;

  /// No description provided for @typeDeleteToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Type DELETE to confirm'**
  String get typeDeleteToConfirm;

  /// No description provided for @deleteForever.
  ///
  /// In en, this message translates to:
  /// **'Delete forever'**
  String get deleteForever;

  /// No description provided for @dashServerError.
  ///
  /// In en, this message translates to:
  /// **'Server error ({status}). Please try again.'**
  String dashServerError(Object status);

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @dashCouldNotLoadPage.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this page'**
  String get dashCouldNotLoadPage;

  /// No description provided for @reasonRequired.
  ///
  /// In en, this message translates to:
  /// **'Reason (required)'**
  String get reasonRequired;

  /// No description provided for @noteOptional.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptional;

  /// No description provided for @statusLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get statusLive;

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get statusAccepted;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get statusDeclined;

  /// No description provided for @statusSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get statusSuspended;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get statusEarned;

  /// No description provided for @statusComingUp.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get statusComingUp;

  /// No description provided for @peopleCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String peopleCount(int count);

  /// No description provided for @bookingCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 booking} other{{count} bookings}}'**
  String bookingCount(int count);

  /// No description provided for @photoCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo} other{{count} photos}}'**
  String photoCount(int count);

  /// No description provided for @reviewCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 review} other{{count} reviews}}'**
  String reviewCount(int count);

  /// No description provided for @moodCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get moodCity;

  /// No description provided for @moodMountain.
  ///
  /// In en, this message translates to:
  /// **'Mountain'**
  String get moodMountain;

  /// No description provided for @moodSea.
  ///
  /// In en, this message translates to:
  /// **'Seaside'**
  String get moodSea;

  /// No description provided for @moodCountryside.
  ///
  /// In en, this message translates to:
  /// **'Countryside'**
  String get moodCountryside;

  /// No description provided for @reasonFake.
  ///
  /// In en, this message translates to:
  /// **'Fake or untrue'**
  String get reasonFake;

  /// No description provided for @reasonOffensive.
  ///
  /// In en, this message translates to:
  /// **'Offensive'**
  String get reasonOffensive;

  /// No description provided for @reasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get reasonSpam;

  /// No description provided for @reasonScam.
  ///
  /// In en, this message translates to:
  /// **'Scam'**
  String get reasonScam;

  /// No description provided for @reasonUnsafe.
  ///
  /// In en, this message translates to:
  /// **'Unsafe'**
  String get reasonUnsafe;

  /// No description provided for @reasonWrongInfo.
  ///
  /// In en, this message translates to:
  /// **'Wrong information'**
  String get reasonWrongInfo;

  /// No description provided for @reasonBadTreatment.
  ///
  /// In en, this message translates to:
  /// **'Bad treatment by host'**
  String get reasonBadTreatment;

  /// No description provided for @reasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reasonOther;

  /// No description provided for @hostDashboard.
  ///
  /// In en, this message translates to:
  /// **'Host dashboard'**
  String get hostDashboard;

  /// No description provided for @hostMyListings.
  ///
  /// In en, this message translates to:
  /// **'My listings'**
  String get hostMyListings;

  /// No description provided for @hostNewListing.
  ///
  /// In en, this message translates to:
  /// **'New listing'**
  String get hostNewListing;

  /// No description provided for @hostEditListing.
  ///
  /// In en, this message translates to:
  /// **'Edit listing'**
  String get hostEditListing;

  /// No description provided for @hostBookingRequests.
  ///
  /// In en, this message translates to:
  /// **'Booking requests'**
  String get hostBookingRequests;

  /// No description provided for @hostReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get hostReviews;

  /// No description provided for @hostEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get hostEarnings;

  /// No description provided for @hostGoodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get hostGoodMorning;

  /// No description provided for @hostGoodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get hostGoodAfternoon;

  /// No description provided for @hostGoodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get hostGoodEvening;

  /// No description provided for @hostHomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Here\'s what\'s happening with your listings today.'**
  String get hostHomeSubtitle;

  /// No description provided for @hostCouldNotLoadDashboard.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your dashboard'**
  String get hostCouldNotLoadDashboard;

  /// No description provided for @hostLiveListings.
  ///
  /// In en, this message translates to:
  /// **'Live listings'**
  String get hostLiveListings;

  /// No description provided for @hostWaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'{count} waiting for approval'**
  String hostWaitingApproval(int count);

  /// No description provided for @hostNewBookingRequests.
  ///
  /// In en, this message translates to:
  /// **'New booking requests'**
  String get hostNewBookingRequests;

  /// No description provided for @hostAverageRating.
  ///
  /// In en, this message translates to:
  /// **'Average rating'**
  String get hostAverageRating;

  /// No description provided for @hostEstimatedEarnings.
  ///
  /// In en, this message translates to:
  /// **'Estimated earnings'**
  String get hostEstimatedEarnings;

  /// No description provided for @hostFromFinishedTrips.
  ///
  /// In en, this message translates to:
  /// **'From finished trips'**
  String get hostFromFinishedTrips;

  /// No description provided for @hostNoNewRequests.
  ///
  /// In en, this message translates to:
  /// **'No new requests'**
  String get hostNoNewRequests;

  /// No description provided for @hostAllCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up.'**
  String get hostAllCaughtUp;

  /// No description provided for @hostLatestReviews.
  ///
  /// In en, this message translates to:
  /// **'Latest reviews'**
  String get hostLatestReviews;

  /// No description provided for @hostNoReviewsYet.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get hostNoReviewsYet;

  /// No description provided for @hostReviewsWillShow.
  ///
  /// In en, this message translates to:
  /// **'Reviews from travelers will show here.'**
  String get hostReviewsWillShow;

  /// No description provided for @hostNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs your attention'**
  String get hostNeedsAttention;

  /// No description provided for @hostListingNotApproved.
  ///
  /// In en, this message translates to:
  /// **'“{name}” was not approved'**
  String hostListingNotApproved(Object name);

  /// No description provided for @hostListingNotApprovedReason.
  ///
  /// In en, this message translates to:
  /// **'“{name}” was not approved: {reason}'**
  String hostListingNotApprovedReason(Object name, Object reason);

  /// No description provided for @hostFixAndResend.
  ///
  /// In en, this message translates to:
  /// **'Fix and resend'**
  String get hostFixAndResend;

  /// No description provided for @hostBookingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Accept or decline. After you accept, contact the traveler by phone — payment happens directly between you.'**
  String get hostBookingsSubtitle;

  /// No description provided for @hostFilterNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get hostFilterNew;

  /// No description provided for @hostFilterUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get hostFilterUpcoming;

  /// No description provided for @hostFilterPast.
  ///
  /// In en, this message translates to:
  /// **'Past & closed'**
  String get hostFilterPast;

  /// No description provided for @hostCouldNotLoadBookings.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load bookings'**
  String get hostCouldNotLoadBookings;

  /// No description provided for @hostNoUpcomingBookings.
  ///
  /// In en, this message translates to:
  /// **'No upcoming bookings'**
  String get hostNoUpcomingBookings;

  /// No description provided for @hostNothingHereYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get hostNothingHereYet;

  /// No description provided for @hostBookingAccepted.
  ///
  /// In en, this message translates to:
  /// **'Booking accepted. Please contact the traveler.'**
  String get hostBookingAccepted;

  /// No description provided for @hostDeclineQuestion.
  ///
  /// In en, this message translates to:
  /// **'Decline this request?'**
  String get hostDeclineQuestion;

  /// No description provided for @hostDeclineReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Reason (the traveler will see this)'**
  String get hostDeclineReasonLabel;

  /// No description provided for @hostDeclineReasonHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Fully booked that day'**
  String get hostDeclineReasonHint;

  /// No description provided for @hostDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get hostDecline;

  /// No description provided for @hostAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get hostAccept;

  /// No description provided for @hostRequestDeclined.
  ///
  /// In en, this message translates to:
  /// **'Request declined.'**
  String get hostRequestDeclined;

  /// No description provided for @hostListingFallback.
  ///
  /// In en, this message translates to:
  /// **'Listing'**
  String get hostListingFallback;

  /// No description provided for @hostYourReason.
  ///
  /// In en, this message translates to:
  /// **'Your reason: {reason}'**
  String hostYourReason(Object reason);

  /// No description provided for @hostDeleteListingQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String hostDeleteListingQuestion(Object name);

  /// No description provided for @hostDeleteListingWarning.
  ///
  /// In en, this message translates to:
  /// **'This removes the listing, its photos, bookings and reviews. It cannot be undone.'**
  String get hostDeleteListingWarning;

  /// No description provided for @hostKeepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get hostKeepIt;

  /// No description provided for @hostListingDeleted.
  ///
  /// In en, this message translates to:
  /// **'Listing deleted.'**
  String get hostListingDeleted;

  /// No description provided for @hostListingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'New and edited listings are checked by an admin before travelers can see them.'**
  String get hostListingsSubtitle;

  /// No description provided for @hostCouldNotLoadListings.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your listings'**
  String get hostCouldNotLoadListings;

  /// No description provided for @hostNoListingsYet.
  ///
  /// In en, this message translates to:
  /// **'No listings yet'**
  String get hostNoListingsYet;

  /// No description provided for @hostNoListingsYetMessage.
  ///
  /// In en, this message translates to:
  /// **'Add your first tour, restaurant or activity. It goes live once an admin approves it.'**
  String get hostNoListingsYetMessage;

  /// No description provided for @hostCreateListing.
  ///
  /// In en, this message translates to:
  /// **'Create a listing'**
  String get hostCreateListing;

  /// No description provided for @hostNoListingsMatch.
  ///
  /// In en, this message translates to:
  /// **'No listings match'**
  String get hostNoListingsMatch;

  /// No description provided for @hostFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String hostFilterAll(int count);

  /// No description provided for @hostFilterLive.
  ///
  /// In en, this message translates to:
  /// **'Live ({count})'**
  String hostFilterLive(int count);

  /// No description provided for @hostFilterPending.
  ///
  /// In en, this message translates to:
  /// **'Pending ({count})'**
  String hostFilterPending(int count);

  /// No description provided for @hostFilterRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected ({count})'**
  String hostFilterRejected(int count);

  /// No description provided for @hostFilterSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended ({count})'**
  String hostFilterSuspended(int count);

  /// No description provided for @hostSearchListings.
  ///
  /// In en, this message translates to:
  /// **'Search my listings'**
  String get hostSearchListings;

  /// No description provided for @hostNoPrice.
  ///
  /// In en, this message translates to:
  /// **'No price'**
  String get hostNoPrice;

  /// No description provided for @hostPerPerson.
  ///
  /// In en, this message translates to:
  /// **'{price} / person'**
  String hostPerPerson(Object price);

  /// No description provided for @hostBookable.
  ///
  /// In en, this message translates to:
  /// **'Bookable'**
  String get hostBookable;

  /// No description provided for @hostNotBookable.
  ///
  /// In en, this message translates to:
  /// **'Not bookable'**
  String get hostNotBookable;

  /// No description provided for @hostAdminNote.
  ///
  /// In en, this message translates to:
  /// **'Admin: {reason}'**
  String hostAdminNote(Object reason);

  /// No description provided for @hostEarningsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'An estimate from your finished trips.'**
  String get hostEarningsSubtitle;

  /// No description provided for @hostCouldNotLoadEarnings.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load earnings'**
  String get hostCouldNotLoadEarnings;

  /// No description provided for @hostEarnedSoFar.
  ///
  /// In en, this message translates to:
  /// **'Earned so far'**
  String get hostEarnedSoFar;

  /// No description provided for @hostFinishedTrips.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 finished trip} other{{count} finished trips}}'**
  String hostFinishedTrips(int count);

  /// No description provided for @hostComingUp.
  ///
  /// In en, this message translates to:
  /// **'Coming up'**
  String get hostComingUp;

  /// No description provided for @hostAcceptedNotFinished.
  ///
  /// In en, this message translates to:
  /// **'{count} accepted, not finished yet'**
  String hostAcceptedNotFinished(int count);

  /// No description provided for @hostThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get hostThisMonth;

  /// No description provided for @hostGuestsHosted.
  ///
  /// In en, this message translates to:
  /// **'Guests hosted'**
  String get hostGuestsHosted;

  /// No description provided for @hostLast6Months.
  ///
  /// In en, this message translates to:
  /// **'Last 6 months'**
  String get hostLast6Months;

  /// No description provided for @hostByListing.
  ///
  /// In en, this message translates to:
  /// **'By listing'**
  String get hostByListing;

  /// No description provided for @hostNoFinishedTrips.
  ///
  /// In en, this message translates to:
  /// **'No finished trips yet'**
  String get hostNoFinishedTrips;

  /// No description provided for @hostNoFinishedTripsMessage.
  ///
  /// In en, this message translates to:
  /// **'Earnings show here once a trip is finished.'**
  String get hostNoFinishedTripsMessage;

  /// No description provided for @hostMoneyPerBooking.
  ///
  /// In en, this message translates to:
  /// **'Money per booking'**
  String get hostMoneyPerBooking;

  /// No description provided for @hostNoAcceptedBookings.
  ///
  /// In en, this message translates to:
  /// **'No accepted bookings yet'**
  String get hostNoAcceptedBookings;

  /// No description provided for @hostNoAcceptedBookingsMessage.
  ///
  /// In en, this message translates to:
  /// **'Accept a booking request and it shows up here.'**
  String get hostNoAcceptedBookingsMessage;

  /// No description provided for @hostNoPriceSet.
  ///
  /// In en, this message translates to:
  /// **'no price set'**
  String get hostNoPriceSet;

  /// No description provided for @hostNoPriceWarning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 booking counts} other{{count} bookings count}} as \$0 because the listing has no price. Open Listings → Edit and fill in \"Price per person\" (the listing goes back to admin review).'**
  String hostNoPriceWarning(int count);

  /// No description provided for @hostPaymentInfo.
  ///
  /// In en, this message translates to:
  /// **'Travelers pay you directly — AngkorGo does not handle money yet, so there are no payouts and we never ask for bank details. In-app payouts are planned for version 2.'**
  String get hostPaymentInfo;

  /// No description provided for @hostReviewsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Thank travelers and answer questions — replies are public.'**
  String get hostReviewsSubtitle;

  /// No description provided for @hostCouldNotLoadReviews.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load reviews'**
  String get hostCouldNotLoadReviews;

  /// No description provided for @hostNoReviewsYetMessage.
  ///
  /// In en, this message translates to:
  /// **'When travelers review your listings, they show here.'**
  String get hostNoReviewsYetMessage;

  /// No description provided for @hostNeedsReply.
  ///
  /// In en, this message translates to:
  /// **'Needs a reply ({count})'**
  String hostNeedsReply(int count);

  /// No description provided for @hostNoReviewsMatch.
  ///
  /// In en, this message translates to:
  /// **'No reviews match these filters'**
  String get hostNoReviewsMatch;

  /// No description provided for @hostVerifiedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} verified'**
  String hostVerifiedCount(int count);

  /// No description provided for @hostReplyRemoved.
  ///
  /// In en, this message translates to:
  /// **'Reply removed.'**
  String get hostReplyRemoved;

  /// No description provided for @hostReplyPosted.
  ///
  /// In en, this message translates to:
  /// **'Reply posted.'**
  String get hostReplyPosted;

  /// No description provided for @hostReportReview.
  ///
  /// In en, this message translates to:
  /// **'Report this review'**
  String get hostReportReview;

  /// No description provided for @hostReportReviewInfo.
  ///
  /// In en, this message translates to:
  /// **'An admin will check it. If the report is upheld, the review is removed. Hosts can have 3 open reports at a time.'**
  String get hostReportReviewInfo;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @hostExplainWrong.
  ///
  /// In en, this message translates to:
  /// **'Explain what is wrong'**
  String get hostExplainWrong;

  /// No description provided for @hostAtLeast20.
  ///
  /// In en, this message translates to:
  /// **'At least 20 characters.'**
  String get hostAtLeast20;

  /// No description provided for @hostSendReport.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get hostSendReport;

  /// No description provided for @hostReportSent.
  ///
  /// In en, this message translates to:
  /// **'Report sent to the admin.'**
  String get hostReportSent;

  /// No description provided for @hostVerifiedVisit.
  ///
  /// In en, this message translates to:
  /// **'✓ Verified visit'**
  String get hostVerifiedVisit;

  /// No description provided for @hostYourReply.
  ///
  /// In en, this message translates to:
  /// **'Your reply'**
  String get hostYourReply;

  /// No description provided for @hostYourPublicReply.
  ///
  /// In en, this message translates to:
  /// **'Your public reply'**
  String get hostYourPublicReply;

  /// No description provided for @hostReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Thank you for visiting…'**
  String get hostReplyHint;

  /// No description provided for @hostPostReply.
  ///
  /// In en, this message translates to:
  /// **'Post reply'**
  String get hostPostReply;

  /// No description provided for @hostRemoveReply.
  ///
  /// In en, this message translates to:
  /// **'Remove reply'**
  String get hostRemoveReply;

  /// No description provided for @hostReply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get hostReply;

  /// No description provided for @hostEditReply.
  ///
  /// In en, this message translates to:
  /// **'Edit reply'**
  String get hostEditReply;

  /// No description provided for @hostReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get hostReport;

  /// No description provided for @hostBadFileType.
  ///
  /// In en, this message translates to:
  /// **'{file}: use JPG, PNG or WEBP.'**
  String hostBadFileType(Object file);

  /// No description provided for @hostFileTooBig.
  ///
  /// In en, this message translates to:
  /// **'{file} is bigger than 5 MB.'**
  String hostFileTooBig(Object file);

  /// No description provided for @hostNeedName.
  ///
  /// In en, this message translates to:
  /// **'Please give your listing a name.'**
  String get hostNeedName;

  /// No description provided for @hostPriceNumber.
  ///
  /// In en, this message translates to:
  /// **'Price must be a number, e.g. 18 or 12.50'**
  String get hostPriceNumber;

  /// No description provided for @hostPriceRequired.
  ///
  /// In en, this message translates to:
  /// **'Please set a price per person. It is required when travelers can book this listing.'**
  String get hostPriceRequired;

  /// No description provided for @hostMaxPeopleRange.
  ///
  /// In en, this message translates to:
  /// **'Max people must be between 1 and 100.'**
  String get hostMaxPeopleRange;

  /// No description provided for @hostLatLngError.
  ///
  /// In en, this message translates to:
  /// **'Enter both latitude and longitude as numbers (or leave both empty).'**
  String get hostLatLngError;

  /// No description provided for @hostSavedNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'Saved. Changes to the main details are checked by an admin first.'**
  String get hostSavedNeedsReview;

  /// No description provided for @hostSentForApproval.
  ///
  /// In en, this message translates to:
  /// **'Listing sent for approval!'**
  String get hostSentForApproval;

  /// No description provided for @hostStatusLine.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String hostStatusLine(Object status);

  /// No description provided for @hostNewListingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell travelers what makes your place special.'**
  String get hostNewListingSubtitle;

  /// No description provided for @hostSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get hostSaveChanges;

  /// No description provided for @hostSendForApproval.
  ///
  /// In en, this message translates to:
  /// **'Send for approval'**
  String get hostSendForApproval;

  /// No description provided for @hostLiveEditNote.
  ///
  /// In en, this message translates to:
  /// **'This listing is live. Changing the name, description, photo, category, mood or price hides it until an admin approves it again. Hours, contact, booking and location update right away.'**
  String get hostLiveEditNote;

  /// No description provided for @hostBasics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get hostBasics;

  /// No description provided for @hostListingName.
  ///
  /// In en, this message translates to:
  /// **'Listing name'**
  String get hostListingName;

  /// No description provided for @hostListingNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Tonle Sap Sunset Cruise'**
  String get hostListingNameHint;

  /// No description provided for @hostCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get hostCategory;

  /// No description provided for @hostCatSee.
  ///
  /// In en, this message translates to:
  /// **'See — sights & landmarks'**
  String get hostCatSee;

  /// No description provided for @hostCatEat.
  ///
  /// In en, this message translates to:
  /// **'Eat — food & drink'**
  String get hostCatEat;

  /// No description provided for @hostCatDo.
  ///
  /// In en, this message translates to:
  /// **'Do — tours & activities'**
  String get hostCatDo;

  /// No description provided for @hostMood.
  ///
  /// In en, this message translates to:
  /// **'Mood'**
  String get hostMood;

  /// No description provided for @hostNoMood.
  ///
  /// In en, this message translates to:
  /// **'No mood'**
  String get hostNoMood;

  /// No description provided for @hostDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get hostDescription;

  /// No description provided for @hostDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'What will travelers see, eat or do? What should they bring?'**
  String get hostDescriptionHint;

  /// No description provided for @hostPriceAndBooking.
  ///
  /// In en, this message translates to:
  /// **'Price & booking'**
  String get hostPriceAndBooking;

  /// No description provided for @hostPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price per person (USD)'**
  String get hostPriceLabel;

  /// No description provided for @hostPriceRequiredHelper.
  ///
  /// In en, this message translates to:
  /// **'Required when travelers can book.'**
  String get hostPriceRequiredHelper;

  /// No description provided for @hostLeaveEmptyIfFree.
  ///
  /// In en, this message translates to:
  /// **'Leave empty if free.'**
  String get hostLeaveEmptyIfFree;

  /// No description provided for @hostOpeningHours.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get hostOpeningHours;

  /// No description provided for @hostOpeningHoursHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Daily 3–7 pm'**
  String get hostOpeningHoursHint;

  /// No description provided for @hostCanBook.
  ///
  /// In en, this message translates to:
  /// **'Travelers can send booking requests'**
  String get hostCanBook;

  /// No description provided for @hostCanBookSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You accept or decline each request. No payment in the app.'**
  String get hostCanBookSubtitle;

  /// No description provided for @hostMaxPeople.
  ///
  /// In en, this message translates to:
  /// **'Max people per booking'**
  String get hostMaxPeople;

  /// No description provided for @hostContactLocation.
  ///
  /// In en, this message translates to:
  /// **'Contact & location'**
  String get hostContactLocation;

  /// No description provided for @hostContactPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone'**
  String get hostContactPhone;

  /// No description provided for @hostLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get hostLatitude;

  /// No description provided for @hostLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get hostLongitude;

  /// No description provided for @hostMapsTip.
  ///
  /// In en, this message translates to:
  /// **'Tip: in Google Maps, right-click your place and click the numbers to copy them.'**
  String get hostMapsTip;

  /// No description provided for @hostPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get hostPhotos;

  /// No description provided for @hostAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get hostAdd;

  /// No description provided for @hostClickToAddPhotos.
  ///
  /// In en, this message translates to:
  /// **'Click to add photos'**
  String get hostClickToAddPhotos;

  /// No description provided for @hostPhotoRules.
  ///
  /// In en, this message translates to:
  /// **'JPG, PNG or WEBP · max 5 MB each'**
  String get hostPhotoRules;

  /// No description provided for @hostNewPhoto.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get hostNewPhoto;

  /// No description provided for @hostPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get hostPreview;

  /// No description provided for @hostWhatNext.
  ///
  /// In en, this message translates to:
  /// **'What happens next: an admin checks your listing, usually within a day. You will see it as “Live” in My listings once approved.'**
  String get hostWhatNext;

  /// No description provided for @hostPreviewName.
  ///
  /// In en, this message translates to:
  /// **'Your listing name'**
  String get hostPreviewName;

  /// No description provided for @hostPreviewDesc.
  ///
  /// In en, this message translates to:
  /// **'Your description will show here.'**
  String get hostPreviewDesc;

  /// No description provided for @hostFromPrice.
  ///
  /// In en, this message translates to:
  /// **'From {price} / person'**
  String hostFromPrice(Object price);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'km', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'km':
      return AppLocalizationsKm();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
