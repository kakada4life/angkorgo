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

  /// No description provided for @adminConsole.
  ///
  /// In en, this message translates to:
  /// **'Admin console'**
  String get adminConsole;

  /// No description provided for @adminOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get adminOverview;

  /// No description provided for @adminHosts.
  ///
  /// In en, this message translates to:
  /// **'Hosts'**
  String get adminHosts;

  /// No description provided for @adminAllListings.
  ///
  /// In en, this message translates to:
  /// **'All listings'**
  String get adminAllListings;

  /// No description provided for @adminReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get adminReports;

  /// No description provided for @adminUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminUsers;

  /// No description provided for @adminActionLog.
  ///
  /// In en, this message translates to:
  /// **'Action log'**
  String get adminActionLog;

  /// No description provided for @adminOverviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep AngkorGo safe and up to date.'**
  String get adminOverviewSubtitle;

  /// No description provided for @adminHostApplications.
  ///
  /// In en, this message translates to:
  /// **'Host applications'**
  String get adminHostApplications;

  /// No description provided for @adminWaitingDecision.
  ///
  /// In en, this message translates to:
  /// **'waiting for a decision'**
  String get adminWaitingDecision;

  /// No description provided for @adminListingsToReview.
  ///
  /// In en, this message translates to:
  /// **'Listings to review'**
  String get adminListingsToReview;

  /// No description provided for @adminNewOrEdited.
  ///
  /// In en, this message translates to:
  /// **'new or edited'**
  String get adminNewOrEdited;

  /// No description provided for @adminOpenReports.
  ///
  /// In en, this message translates to:
  /// **'Open reports'**
  String get adminOpenReports;

  /// No description provided for @adminReviewsAndPlaces.
  ///
  /// In en, this message translates to:
  /// **'reviews and places'**
  String get adminReviewsAndPlaces;

  /// No description provided for @adminUserCounts.
  ///
  /// In en, this message translates to:
  /// **'{travelers} travelers · {hosts} hosts'**
  String adminUserCounts(int travelers, int hosts);

  /// No description provided for @adminSuspendedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} suspended'**
  String adminSuspendedCount(int count);

  /// No description provided for @adminToDo.
  ///
  /// In en, this message translates to:
  /// **'To do'**
  String get adminToDo;

  /// No description provided for @adminAllClear.
  ///
  /// In en, this message translates to:
  /// **'All clear!'**
  String get adminAllClear;

  /// No description provided for @adminNothingWaiting.
  ///
  /// In en, this message translates to:
  /// **'Nothing is waiting for a decision.'**
  String get adminNothingWaiting;

  /// No description provided for @adminTodoHostApplication.
  ///
  /// In en, this message translates to:
  /// **'Host application: {name}'**
  String adminTodoHostApplication(Object name);

  /// No description provided for @adminApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied {date}'**
  String adminApplied(Object date);

  /// No description provided for @adminTodoListing.
  ///
  /// In en, this message translates to:
  /// **'Listing: {name}'**
  String adminTodoListing(Object name);

  /// No description provided for @adminByHost.
  ///
  /// In en, this message translates to:
  /// **'by {name}'**
  String adminByHost(Object name);

  /// No description provided for @adminUnknownHost.
  ///
  /// In en, this message translates to:
  /// **'unknown host'**
  String get adminUnknownHost;

  /// No description provided for @adminTodoReport.
  ///
  /// In en, this message translates to:
  /// **'Report on a {type}: {reason}'**
  String adminTodoReport(Object type, Object reason);

  /// No description provided for @adminFromUser.
  ///
  /// In en, this message translates to:
  /// **'from {name}'**
  String adminFromUser(Object name);

  /// No description provided for @adminAUser.
  ///
  /// In en, this message translates to:
  /// **'a user'**
  String get adminAUser;

  /// No description provided for @adminTargetReview.
  ///
  /// In en, this message translates to:
  /// **'review'**
  String get adminTargetReview;

  /// No description provided for @adminTargetPlace.
  ///
  /// In en, this message translates to:
  /// **'listing'**
  String get adminTargetPlace;

  /// No description provided for @adminTargetHostApplication.
  ///
  /// In en, this message translates to:
  /// **'host application'**
  String get adminTargetHostApplication;

  /// No description provided for @adminTargetUser.
  ///
  /// In en, this message translates to:
  /// **'user'**
  String get adminTargetUser;

  /// No description provided for @adminRecentDecisions.
  ///
  /// In en, this message translates to:
  /// **'Recent decisions'**
  String get adminRecentDecisions;

  /// No description provided for @adminFullLog.
  ///
  /// In en, this message translates to:
  /// **'Full log'**
  String get adminFullLog;

  /// No description provided for @adminNoDecisions.
  ///
  /// In en, this message translates to:
  /// **'No decisions yet'**
  String get adminNoDecisions;

  /// No description provided for @adminDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get adminDefaultName;

  /// No description provided for @adminDefaultUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get adminDefaultUser;

  /// No description provided for @actionApproveHost.
  ///
  /// In en, this message translates to:
  /// **'Approved host'**
  String get actionApproveHost;

  /// No description provided for @actionRejectHost.
  ///
  /// In en, this message translates to:
  /// **'Rejected host'**
  String get actionRejectHost;

  /// No description provided for @actionSuspendUser.
  ///
  /// In en, this message translates to:
  /// **'Suspended user'**
  String get actionSuspendUser;

  /// No description provided for @actionUnsuspendUser.
  ///
  /// In en, this message translates to:
  /// **'Restored user'**
  String get actionUnsuspendUser;

  /// No description provided for @actionUpholdReport.
  ///
  /// In en, this message translates to:
  /// **'Upheld report'**
  String get actionUpholdReport;

  /// No description provided for @actionRejectReport.
  ///
  /// In en, this message translates to:
  /// **'Rejected report'**
  String get actionRejectReport;

  /// No description provided for @actionPlaceApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved listing'**
  String get actionPlaceApproved;

  /// No description provided for @actionPlaceRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected listing'**
  String get actionPlaceRejected;

  /// No description provided for @actionPlaceSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended listing'**
  String get actionPlaceSuspended;

  /// No description provided for @actionPlacePending.
  ///
  /// In en, this message translates to:
  /// **'Listing back to review'**
  String get actionPlacePending;

  /// No description provided for @adminHostsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Travelers apply to become hosts. Approving one lets them create listings.'**
  String get adminHostsSubtitle;

  /// No description provided for @adminTabWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get adminTabWaiting;

  /// No description provided for @adminTabApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get adminTabApproved;

  /// No description provided for @adminTabRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get adminTabRejected;

  /// No description provided for @adminTabAllHosts.
  ///
  /// In en, this message translates to:
  /// **'All hosts'**
  String get adminTabAllHosts;

  /// No description provided for @adminNoApplications.
  ///
  /// In en, this message translates to:
  /// **'No applications waiting'**
  String get adminNoApplications;

  /// No description provided for @adminNoHosts.
  ///
  /// In en, this message translates to:
  /// **'No hosts yet'**
  String get adminNoHosts;

  /// No description provided for @adminRejectQuestion.
  ///
  /// In en, this message translates to:
  /// **'Reject {name}?'**
  String adminRejectQuestion(Object name);

  /// No description provided for @adminRejectApplicationMessage.
  ///
  /// In en, this message translates to:
  /// **'The applicant will see this reason and can apply again.'**
  String get adminRejectApplicationMessage;

  /// No description provided for @adminRejectApplicationHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Please add a real phone number'**
  String get adminRejectApplicationHint;

  /// No description provided for @adminReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get adminReject;

  /// No description provided for @adminApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get adminApprove;

  /// No description provided for @adminApproveNow.
  ///
  /// In en, this message translates to:
  /// **'Approve now'**
  String get adminApproveNow;

  /// No description provided for @adminSuspend.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get adminSuspend;

  /// No description provided for @adminRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get adminRestore;

  /// No description provided for @adminNowHost.
  ///
  /// In en, this message translates to:
  /// **'{name} is now a host.'**
  String adminNowHost(Object name);

  /// No description provided for @adminApplicationRejected.
  ///
  /// In en, this message translates to:
  /// **'Application rejected.'**
  String get adminApplicationRejected;

  /// No description provided for @adminSuspendQuestion.
  ///
  /// In en, this message translates to:
  /// **'Suspend {name}?'**
  String adminSuspendQuestion(Object name);

  /// No description provided for @adminThisHost.
  ///
  /// In en, this message translates to:
  /// **'this host'**
  String get adminThisHost;

  /// No description provided for @adminThisUser.
  ///
  /// In en, this message translates to:
  /// **'this user'**
  String get adminThisUser;

  /// No description provided for @adminSuspendHostMessage.
  ///
  /// In en, this message translates to:
  /// **'Their listings are hidden from travelers and they can no longer book, review or report.'**
  String get adminSuspendHostMessage;

  /// No description provided for @adminHostRestored.
  ///
  /// In en, this message translates to:
  /// **'Host restored.'**
  String get adminHostRestored;

  /// No description provided for @adminHostSuspended.
  ///
  /// In en, this message translates to:
  /// **'Host suspended.'**
  String get adminHostSuspended;

  /// No description provided for @adminJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined {date}'**
  String adminJoined(Object date);

  /// No description provided for @adminApplicant.
  ///
  /// In en, this message translates to:
  /// **'Applicant: {name}'**
  String adminApplicant(Object name);

  /// No description provided for @adminUnknown.
  ///
  /// In en, this message translates to:
  /// **'unknown'**
  String get adminUnknown;

  /// No description provided for @adminSuspendedTag.
  ///
  /// In en, this message translates to:
  /// **'(suspended)'**
  String get adminSuspendedTag;

  /// No description provided for @adminReasonLine.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String adminReasonLine(Object reason);

  /// No description provided for @adminListingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check new and edited listings before travelers see them.'**
  String get adminListingsSubtitle;

  /// No description provided for @adminTabToReview.
  ///
  /// In en, this message translates to:
  /// **'To review'**
  String get adminTabToReview;

  /// No description provided for @adminSearchNameOrHost.
  ///
  /// In en, this message translates to:
  /// **'Search name or host'**
  String get adminSearchNameOrHost;

  /// No description provided for @adminNothingToReview.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review'**
  String get adminNothingToReview;

  /// No description provided for @adminNiceWork.
  ///
  /// In en, this message translates to:
  /// **'Nice work!'**
  String get adminNiceWork;

  /// No description provided for @adminNoListingsHere.
  ///
  /// In en, this message translates to:
  /// **'No listings here'**
  String get adminNoListingsHere;

  /// No description provided for @adminRejectListingMessage.
  ///
  /// In en, this message translates to:
  /// **'The host sees this reason and can fix the listing.'**
  String get adminRejectListingMessage;

  /// No description provided for @adminSuspendListingMessage.
  ///
  /// In en, this message translates to:
  /// **'The listing is hidden from travelers right away.'**
  String get adminSuspendListingMessage;

  /// No description provided for @adminRejectListingHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Photos are blurry, please add clearer ones'**
  String get adminRejectListingHint;

  /// No description provided for @adminSuspendListingHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Several reports of unsafe boats'**
  String get adminSuspendListingHint;

  /// No description provided for @adminListingLive.
  ///
  /// In en, this message translates to:
  /// **'“{name}” is live.'**
  String adminListingLive(Object name);

  /// No description provided for @adminListingRejected.
  ///
  /// In en, this message translates to:
  /// **'Listing rejected.'**
  String get adminListingRejected;

  /// No description provided for @adminListingSuspended.
  ///
  /// In en, this message translates to:
  /// **'Listing suspended.'**
  String get adminListingSuspended;

  /// No description provided for @adminHostLine.
  ///
  /// In en, this message translates to:
  /// **'Host: {name}'**
  String adminHostLine(Object name);

  /// No description provided for @adminNone.
  ///
  /// In en, this message translates to:
  /// **'none'**
  String get adminNone;

  /// No description provided for @adminBookableMax.
  ///
  /// In en, this message translates to:
  /// **'bookable (max {count})'**
  String adminBookableMax(int count);

  /// No description provided for @adminCheckMaps.
  ///
  /// In en, this message translates to:
  /// **'Check on Google Maps'**
  String get adminCheckMaps;

  /// No description provided for @adminLastReason.
  ///
  /// In en, this message translates to:
  /// **'Last reason: {reason}'**
  String adminLastReason(Object reason);

  /// No description provided for @adminNoPhotos.
  ///
  /// In en, this message translates to:
  /// **'No photos'**
  String get adminNoPhotos;

  /// No description provided for @adminReportsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check what travelers and hosts flagged. Look at the reporter\'s track record before deciding.'**
  String get adminReportsSubtitle;

  /// No description provided for @adminTabOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get adminTabOpen;

  /// No description provided for @adminTabUpheld.
  ///
  /// In en, this message translates to:
  /// **'Upheld'**
  String get adminTabUpheld;

  /// No description provided for @adminNoOpenReports.
  ///
  /// In en, this message translates to:
  /// **'No open reports'**
  String get adminNoOpenReports;

  /// No description provided for @adminCommunityGood.
  ///
  /// In en, this message translates to:
  /// **'The community is behaving!'**
  String get adminCommunityGood;

  /// No description provided for @adminNothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get adminNothingHere;

  /// No description provided for @adminUpholdDeleteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Uphold and delete the review?'**
  String get adminUpholdDeleteQuestion;

  /// No description provided for @adminUpholdQuestion.
  ///
  /// In en, this message translates to:
  /// **'Uphold this report?'**
  String get adminUpholdQuestion;

  /// No description provided for @adminRejectReportQuestion.
  ///
  /// In en, this message translates to:
  /// **'Reject this report?'**
  String get adminRejectReportQuestion;

  /// No description provided for @adminUpholdReviewMessage.
  ///
  /// In en, this message translates to:
  /// **'The review is deleted and every other open report on it is closed.'**
  String get adminUpholdReviewMessage;

  /// No description provided for @adminUpholdPlaceMessage.
  ///
  /// In en, this message translates to:
  /// **'After this, suspend the listing or its host if needed.'**
  String get adminUpholdPlaceMessage;

  /// No description provided for @adminRejectReportMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing changes for the reported content.'**
  String get adminRejectReportMessage;

  /// No description provided for @adminUphold.
  ///
  /// In en, this message translates to:
  /// **'Uphold'**
  String get adminUphold;

  /// No description provided for @adminUpholdDelete.
  ///
  /// In en, this message translates to:
  /// **'Uphold & delete review'**
  String get adminUpholdDelete;

  /// No description provided for @adminRejectReport.
  ///
  /// In en, this message translates to:
  /// **'Reject report'**
  String get adminRejectReport;

  /// No description provided for @adminReportUpheld.
  ///
  /// In en, this message translates to:
  /// **'Report upheld.'**
  String get adminReportUpheld;

  /// No description provided for @adminReportRejected.
  ///
  /// In en, this message translates to:
  /// **'Report rejected.'**
  String get adminReportRejected;

  /// No description provided for @adminSuspendListingQuestion.
  ///
  /// In en, this message translates to:
  /// **'Suspend this listing?'**
  String get adminSuspendListingQuestion;

  /// No description provided for @adminHiddenRightAway.
  ///
  /// In en, this message translates to:
  /// **'It is hidden from travelers right away.'**
  String get adminHiddenRightAway;

  /// No description provided for @adminOnTarget.
  ///
  /// In en, this message translates to:
  /// **'on a {type} · {date}'**
  String adminOnTarget(Object type, Object date);

  /// No description provided for @adminReportedBy.
  ///
  /// In en, this message translates to:
  /// **'Reported by {name} ({role})'**
  String adminReportedBy(Object name, Object role);

  /// No description provided for @adminLoadingTrackRecord.
  ///
  /// In en, this message translates to:
  /// **'Loading track record…'**
  String get adminLoadingTrackRecord;

  /// No description provided for @adminTrackRecord.
  ///
  /// In en, this message translates to:
  /// **'{sent} reports sent · {upheld} upheld · {rejected} rejected'**
  String adminTrackRecord(int sent, int upheld, int rejected);

  /// No description provided for @adminRightRate.
  ///
  /// In en, this message translates to:
  /// **'{rate}% were right'**
  String adminRightRate(int rate);

  /// No description provided for @adminNoteLine.
  ///
  /// In en, this message translates to:
  /// **'Admin note: {note}'**
  String adminNoteLine(Object note);

  /// No description provided for @adminReviewGone.
  ///
  /// In en, this message translates to:
  /// **'This review no longer exists (deleted).'**
  String get adminReviewGone;

  /// No description provided for @adminListingGone.
  ///
  /// In en, this message translates to:
  /// **'This listing no longer exists.'**
  String get adminListingGone;

  /// No description provided for @adminOnPlace.
  ///
  /// In en, this message translates to:
  /// **'on {name}'**
  String adminOnPlace(Object name);

  /// No description provided for @adminAListing.
  ///
  /// In en, this message translates to:
  /// **'a listing'**
  String get adminAListing;

  /// No description provided for @adminVerifiedVisitTag.
  ///
  /// In en, this message translates to:
  /// **'verified visit'**
  String get adminVerifiedVisitTag;

  /// No description provided for @adminNoText.
  ///
  /// In en, this message translates to:
  /// **'(no text)'**
  String get adminNoText;

  /// No description provided for @adminSuspendListing.
  ///
  /// In en, this message translates to:
  /// **'Suspend listing'**
  String get adminSuspendListing;

  /// No description provided for @adminUsersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everyone with an AngkorGo account.'**
  String get adminUsersSubtitle;

  /// No description provided for @adminSearchNameOrPhone.
  ///
  /// In en, this message translates to:
  /// **'Search name or phone'**
  String get adminSearchNameOrPhone;

  /// No description provided for @adminFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get adminFilterAll;

  /// No description provided for @adminFilterTravelers.
  ///
  /// In en, this message translates to:
  /// **'Travelers'**
  String get adminFilterTravelers;

  /// No description provided for @adminFilterHosts.
  ///
  /// In en, this message translates to:
  /// **'Hosts'**
  String get adminFilterHosts;

  /// No description provided for @adminFilterAdmins.
  ///
  /// In en, this message translates to:
  /// **'Admins'**
  String get adminFilterAdmins;

  /// No description provided for @adminSuspendedOnly.
  ///
  /// In en, this message translates to:
  /// **'Suspended only'**
  String get adminSuspendedOnly;

  /// No description provided for @adminNoUsersMatch.
  ///
  /// In en, this message translates to:
  /// **'No users match'**
  String get adminNoUsersMatch;

  /// No description provided for @adminSuspendUserMessage.
  ///
  /// In en, this message translates to:
  /// **'They can no longer book, review or report. If they are a host, their listings are hidden.'**
  String get adminSuspendUserMessage;

  /// No description provided for @adminUserRestored.
  ///
  /// In en, this message translates to:
  /// **'User restored.'**
  String get adminUserRestored;

  /// No description provided for @adminUserSuspended.
  ///
  /// In en, this message translates to:
  /// **'User suspended.'**
  String get adminUserSuspended;

  /// No description provided for @adminNoName.
  ///
  /// In en, this message translates to:
  /// **'No name'**
  String get adminNoName;

  /// No description provided for @adminYou.
  ///
  /// In en, this message translates to:
  /// **'{name} (you)'**
  String adminYou(Object name);

  /// No description provided for @adminLogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The last 200 admin decisions. Nothing here can be edited.'**
  String get adminLogSubtitle;

  /// No description provided for @adminLogFilterReviewReports.
  ///
  /// In en, this message translates to:
  /// **'Review reports'**
  String get adminLogFilterReviewReports;

  /// No description provided for @adminLogFilterListings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get adminLogFilterListings;

  /// No description provided for @adminNoActions.
  ///
  /// In en, this message translates to:
  /// **'No actions yet'**
  String get adminNoActions;

  /// No description provided for @thisPlace.
  ///
  /// In en, this message translates to:
  /// **'This place'**
  String get thisPlace;

  /// No description provided for @perPerson.
  ///
  /// In en, this message translates to:
  /// **'/ person'**
  String get perPerson;

  /// No description provided for @askTheHost.
  ///
  /// In en, this message translates to:
  /// **'Ask the host'**
  String get askTheHost;

  /// No description provided for @errorWith.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWith(Object error);

  /// No description provided for @noLocationYet.
  ///
  /// In en, this message translates to:
  /// **'No location set for this place yet.'**
  String get noLocationYet;

  /// No description provided for @couldNotOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Could not open Google Maps.'**
  String get couldNotOpenMaps;

  /// No description provided for @requestToBook.
  ///
  /// In en, this message translates to:
  /// **'Request to book'**
  String get requestToBook;

  /// No description provided for @bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// No description provided for @removeBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get removeBookmark;

  /// No description provided for @bookedThroughAngkorGo.
  ///
  /// In en, this message translates to:
  /// **'Booked through AngkorGo'**
  String get bookedThroughAngkorGo;

  /// No description provided for @tripCancelQuestion.
  ///
  /// In en, this message translates to:
  /// **'Cancel this request?'**
  String get tripCancelQuestion;

  /// No description provided for @tripCancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get tripCancelRequest;

  /// No description provided for @tripRequestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled.'**
  String get tripRequestCancelled;

  /// No description provided for @tripNoHostPhone.
  ///
  /// In en, this message translates to:
  /// **'The host hasn\'t added a phone number yet.'**
  String get tripNoHostPhone;

  /// No description provided for @tripCouldNotOpenPhone.
  ///
  /// In en, this message translates to:
  /// **'Could not open the phone app.'**
  String get tripCouldNotOpenPhone;

  /// No description provided for @tripFinishQuestion.
  ///
  /// In en, this message translates to:
  /// **'Finish this trip?'**
  String get tripFinishQuestion;

  /// No description provided for @tripFinishThenReview.
  ///
  /// In en, this message translates to:
  /// **'You can then write a review.'**
  String get tripFinishThenReview;

  /// No description provided for @tripNotYet.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get tripNotYet;

  /// No description provided for @tripFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish trip'**
  String get tripFinish;

  /// No description provided for @tripMyTrips.
  ///
  /// In en, this message translates to:
  /// **'My trips'**
  String get tripMyTrips;

  /// No description provided for @tripUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get tripUpcoming;

  /// No description provided for @tripPast.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get tripPast;

  /// No description provided for @tripNoPast.
  ///
  /// In en, this message translates to:
  /// **'No past trips yet.'**
  String get tripNoPast;

  /// No description provided for @tripNoUpcoming.
  ///
  /// In en, this message translates to:
  /// **'No upcoming trips.\nOpen a place and tap \"Request to book\".'**
  String get tripNoUpcoming;

  /// No description provided for @tripToday.
  ///
  /// In en, this message translates to:
  /// **'Today, {time}'**
  String tripToday(Object time);

  /// No description provided for @tripWaitingHost.
  ///
  /// In en, this message translates to:
  /// **'Waiting for host'**
  String get tripWaitingHost;

  /// No description provided for @tripConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get tripConfirmed;

  /// No description provided for @tripPlaceFallback.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get tripPlaceFallback;

  /// No description provided for @tripHostSaid.
  ///
  /// In en, this message translates to:
  /// **'Host: {reason}'**
  String tripHostSaid(Object reason);

  /// No description provided for @tripDirections.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get tripDirections;

  /// No description provided for @tripCallHost.
  ///
  /// In en, this message translates to:
  /// **'Call host'**
  String get tripCallHost;

  /// No description provided for @tripWriteReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get tripWriteReview;

  /// No description provided for @tripRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get tripRequestSent;

  /// No description provided for @tripHostReviewing.
  ///
  /// In en, this message translates to:
  /// **'Host is reviewing'**
  String get tripHostReviewing;

  /// No description provided for @tripUsuallyReplies.
  ///
  /// In en, this message translates to:
  /// **'Usually replies within a day'**
  String get tripUsuallyReplies;

  /// No description provided for @tripHostWillContact.
  ///
  /// In en, this message translates to:
  /// **'The host will contact you'**
  String get tripHostWillContact;

  /// No description provided for @placeCouldNotUpdate.
  ///
  /// In en, this message translates to:
  /// **'Could not update: {error}'**
  String placeCouldNotUpdate(Object error);

  /// No description provided for @placeNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description added yet.'**
  String get placeNoDescription;

  /// No description provided for @placePrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get placePrice;

  /// No description provided for @placeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get placeToday;

  /// No description provided for @placeDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get placeDuration;

  /// No description provided for @placeAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get placeAbout;

  /// No description provided for @placeHostedBy.
  ///
  /// In en, this message translates to:
  /// **'Hosted by'**
  String get placeHostedBy;

  /// No description provided for @placeReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get placeReviews;

  /// No description provided for @placeLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get placeLocation;

  /// No description provided for @placeReviewsSoon.
  ///
  /// In en, this message translates to:
  /// **'All reviews are coming soon.'**
  String get placeReviewsSoon;

  /// No description provided for @placeSeeAllReviews.
  ///
  /// In en, this message translates to:
  /// **'See all {count} reviews'**
  String placeSeeAllReviews(int count);

  /// No description provided for @placeReviewCountParen.
  ///
  /// In en, this message translates to:
  /// **'({count} reviews)'**
  String placeReviewCountParen(int count);

  /// No description provided for @placeReadReviews.
  ///
  /// In en, this message translates to:
  /// **'Read reviews'**
  String get placeReadReviews;

  /// No description provided for @placeShowLess.
  ///
  /// In en, this message translates to:
  /// **' Show less'**
  String get placeShowLess;

  /// No description provided for @placeReadMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get placeReadMore;

  /// No description provided for @placeVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get placeVerified;

  /// No description provided for @placeReplyFrom.
  ///
  /// In en, this message translates to:
  /// **'Reply from {name}'**
  String placeReplyFrom(Object name);

  /// No description provided for @placeFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get placeFrom;

  /// No description provided for @placeNotBookable.
  ///
  /// In en, this message translates to:
  /// **'Not bookable yet'**
  String get placeNotBookable;

  /// No description provided for @bookNeedContact.
  ///
  /// In en, this message translates to:
  /// **'Please add your name and phone so the host can reach you.'**
  String get bookNeedContact;

  /// No description provided for @bookRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent! The host will reply, usually within a day.'**
  String get bookRequestSent;

  /// No description provided for @bookCouldNotSend.
  ///
  /// In en, this message translates to:
  /// **'Could not send request: {error}'**
  String bookCouldNotSend(Object error);

  /// No description provided for @bookSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get bookSendRequest;

  /// No description provided for @bookPriceAskHost.
  ///
  /// In en, this message translates to:
  /// **'Price: ask the host'**
  String get bookPriceAskHost;

  /// No description provided for @bookPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get bookPickDate;

  /// No description provided for @bookGuests.
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get bookGuests;

  /// No description provided for @bookPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get bookPeople;

  /// No description provided for @bookFewer.
  ///
  /// In en, this message translates to:
  /// **'Fewer people'**
  String get bookFewer;

  /// No description provided for @bookMore.
  ///
  /// In en, this message translates to:
  /// **'More people'**
  String get bookMore;

  /// No description provided for @bookYourContact.
  ///
  /// In en, this message translates to:
  /// **'Your contact'**
  String get bookYourContact;

  /// No description provided for @bookYourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get bookYourName;

  /// No description provided for @bookNoteForHost.
  ///
  /// In en, this message translates to:
  /// **'Note for the host'**
  String get bookNoteForHost;

  /// No description provided for @bookNoPriceNote.
  ///
  /// In en, this message translates to:
  /// **'This listing has no price yet. Agree on the price with the host by phone or email.'**
  String get bookNoPriceNote;

  /// No description provided for @bookPriceTimesPeople.
  ///
  /// In en, this message translates to:
  /// **'{price} x {people}'**
  String bookPriceTimesPeople(Object price, Object people);

  /// No description provided for @bookServiceFee.
  ///
  /// In en, this message translates to:
  /// **'Service fee'**
  String get bookServiceFee;

  /// No description provided for @bookTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get bookTotal;

  /// No description provided for @bookNothingCharged.
  ///
  /// In en, this message translates to:
  /// **'Nothing is charged now. The host has to accept first, usually within a day. You pay the host directly.'**
  String get bookNothingCharged;

  /// No description provided for @reviewTagFriendlyHost.
  ///
  /// In en, this message translates to:
  /// **'Friendly host'**
  String get reviewTagFriendlyHost;

  /// No description provided for @reviewTagGoodValue.
  ///
  /// In en, this message translates to:
  /// **'Good value'**
  String get reviewTagGoodValue;

  /// No description provided for @reviewTagViews.
  ///
  /// In en, this message translates to:
  /// **'Beautiful views'**
  String get reviewTagViews;

  /// No description provided for @reviewTagEasyToFind.
  ///
  /// In en, this message translates to:
  /// **'Easy to find'**
  String get reviewTagEasyToFind;

  /// No description provided for @reviewTagFood.
  ///
  /// In en, this message translates to:
  /// **'Great food'**
  String get reviewTagFood;

  /// No description provided for @reviewTagFamily.
  ///
  /// In en, this message translates to:
  /// **'Family friendly'**
  String get reviewTagFamily;

  /// No description provided for @reviewRatingPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get reviewRatingPoor;

  /// No description provided for @reviewRatingOkay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get reviewRatingOkay;

  /// No description provided for @reviewRatingGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get reviewRatingGood;

  /// No description provided for @reviewRatingGreat.
  ///
  /// In en, this message translates to:
  /// **'Great'**
  String get reviewRatingGreat;

  /// No description provided for @reviewRatingAmazing.
  ///
  /// In en, this message translates to:
  /// **'Amazing'**
  String get reviewRatingAmazing;

  /// No description provided for @reviewTapStars.
  ///
  /// In en, this message translates to:
  /// **'Tap the stars to give a rating first.'**
  String get reviewTapStars;

  /// No description provided for @reviewPosted.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Your review is posted.'**
  String get reviewPosted;

  /// No description provided for @reviewUpdated.
  ///
  /// In en, this message translates to:
  /// **'Review updated.'**
  String get reviewUpdated;

  /// No description provided for @reviewCouldNotPost.
  ///
  /// In en, this message translates to:
  /// **'Could not post review: {error}'**
  String reviewCouldNotPost(Object error);

  /// No description provided for @reviewPost.
  ///
  /// In en, this message translates to:
  /// **'Post review'**
  String get reviewPost;

  /// No description provided for @reviewUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update review'**
  String get reviewUpdate;

  /// No description provided for @reviewHowWasIt.
  ///
  /// In en, this message translates to:
  /// **'How was it?'**
  String get reviewHowWasIt;

  /// No description provided for @reviewWhatStoodOut.
  ///
  /// In en, this message translates to:
  /// **'What stood out?'**
  String get reviewWhatStoodOut;

  /// No description provided for @reviewTellOthers.
  ///
  /// In en, this message translates to:
  /// **'Tell others about it'**
  String get reviewTellOthers;

  /// No description provided for @reviewHint.
  ///
  /// In en, this message translates to:
  /// **'What should other travelers know?'**
  String get reviewHint;

  /// No description provided for @reviewWrite.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get reviewWrite;

  /// No description provided for @reviewEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit your review'**
  String get reviewEdit;

  /// No description provided for @reviewStars.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}}'**
  String reviewStars(int count);

  /// No description provided for @reviewBadgeBefore.
  ///
  /// In en, this message translates to:
  /// **'✓ Your review will show a “'**
  String get reviewBadgeBefore;

  /// No description provided for @reviewBadgeAfter.
  ///
  /// In en, this message translates to:
  /// **'” badge. The host can reply publicly.'**
  String get reviewBadgeAfter;

  /// No description provided for @aiIdeaQuiet.
  ///
  /// In en, this message translates to:
  /// **'Somewhere quiet with a nice view'**
  String get aiIdeaQuiet;

  /// No description provided for @aiIdeaStreetFood.
  ///
  /// In en, this message translates to:
  /// **'Cheap street food at night'**
  String get aiIdeaStreetFood;

  /// No description provided for @aiIdeaDayTrip.
  ///
  /// In en, this message translates to:
  /// **'A day trip near Phnom Penh'**
  String get aiIdeaDayTrip;

  /// No description provided for @aiIdeaBeach.
  ///
  /// In en, this message translates to:
  /// **'Beach and islands'**
  String get aiIdeaBeach;

  /// No description provided for @aiIdeaTemples.
  ///
  /// In en, this message translates to:
  /// **'Temples at sunrise'**
  String get aiIdeaTemples;

  /// No description provided for @aiError.
  ///
  /// In en, this message translates to:
  /// **'Sorry, I couldn\'t reach the AI right now. Check your internet and try again.'**
  String get aiError;

  /// No description provided for @aiAskAngkorGo.
  ///
  /// In en, this message translates to:
  /// **'Ask AngkorGo'**
  String get aiAskAngkorGo;

  /// No description provided for @aiMoodPrompt.
  ///
  /// In en, this message translates to:
  /// **'Tell me what you’re in the mood for'**
  String get aiMoodPrompt;

  /// No description provided for @aiSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get aiSend;

  /// No description provided for @aiLooking.
  ///
  /// In en, this message translates to:
  /// **'Looking through places for you…'**
  String get aiLooking;

  /// No description provided for @aiNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No exact match yet — try describing it another way.'**
  String get aiNoMatch;

  /// No description provided for @catHeadingSee.
  ///
  /// In en, this message translates to:
  /// **'Top sights to see'**
  String get catHeadingSee;

  /// No description provided for @catHeadingEat.
  ///
  /// In en, this message translates to:
  /// **'Cambodia food scene'**
  String get catHeadingEat;

  /// No description provided for @catHeadingDo.
  ///
  /// In en, this message translates to:
  /// **'Must-do activities'**
  String get catHeadingDo;

  /// No description provided for @catNoPlaces.
  ///
  /// In en, this message translates to:
  /// **'No places here yet.'**
  String get catNoPlaces;

  /// No description provided for @catNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No match for \"{query}\".'**
  String catNoMatch(Object query);

  /// No description provided for @catSearchHint.
  ///
  /// In en, this message translates to:
  /// **'search...'**
  String get catSearchHint;

  /// No description provided for @catAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get catAll;

  /// No description provided for @searchResultsFor.
  ///
  /// In en, this message translates to:
  /// **'Results for \"{query}\"'**
  String searchResultsFor(Object query);

  /// No description provided for @searchNoPlaces.
  ///
  /// In en, this message translates to:
  /// **'No places match \"{query}\".'**
  String searchNoPlaces(Object query);

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @authWebNote.
  ///
  /// In en, this message translates to:
  /// **'An admin checks every host application, usually within a few days. You can log in here once it is approved. Travelers: please use the AngkorGo mobile app.'**
  String get authWebNote;

  /// No description provided for @authHostNote.
  ///
  /// In en, this message translates to:
  /// **'An admin checks every host application, usually within a few days. Until then you can use AngkorGo as a traveler.'**
  String get authHostNote;

  /// No description provided for @authTravelerNote.
  ///
  /// In en, this message translates to:
  /// **'Want to list your place? Choose Host above.'**
  String get authTravelerNote;

  /// No description provided for @authEnterEmailPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email and password.'**
  String get authEnterEmailPassword;

  /// No description provided for @authEnterBusiness.
  ///
  /// In en, this message translates to:
  /// **'Please enter your business name and phone.'**
  String get authEnterBusiness;

  /// No description provided for @authCheckEmailHost.
  ///
  /// In en, this message translates to:
  /// **'Check your email to confirm your account. Your host application was sent to the admin.'**
  String get authCheckEmailHost;

  /// No description provided for @authCheckEmail.
  ///
  /// In en, this message translates to:
  /// **'Check your email to confirm your account.'**
  String get authCheckEmail;

  /// No description provided for @authHostApplicationSent.
  ///
  /// In en, this message translates to:
  /// **'Host application sent. An admin will review it soon.'**
  String get authHostApplicationSent;

  /// No description provided for @authSomethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get authSomethingWrong;

  /// No description provided for @authTypeEmailFirst.
  ///
  /// In en, this message translates to:
  /// **'Type your email first, then tap \"Forgot password?\"'**
  String get authTypeEmailFirst;

  /// No description provided for @authResetSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent to {email}'**
  String authResetSent(Object email);

  /// No description provided for @authTagline.
  ///
  /// In en, this message translates to:
  /// **'Discover Cambodia your way'**
  String get authTagline;

  /// No description provided for @authLogIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get authLogIn;

  /// No description provided for @authSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get authSignUp;

  /// No description provided for @authSignUpAs.
  ///
  /// In en, this message translates to:
  /// **'I want to sign up as'**
  String get authSignUpAs;

  /// No description provided for @authYourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get authYourName;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get authHidePassword;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authCreateHostAccount.
  ///
  /// In en, this message translates to:
  /// **'Create host account'**
  String get authCreateHostAccount;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreateAccount;

  /// No description provided for @authBrandTitle.
  ///
  /// In en, this message translates to:
  /// **'Share Cambodia\nwith travelers.'**
  String get authBrandTitle;

  /// No description provided for @authBrandSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One account for exploring, hosting and managing AngkorGo.'**
  String get authBrandSubtitle;

  /// No description provided for @authBrandPoint1.
  ///
  /// In en, this message translates to:
  /// **'List your tours, food spots and activities'**
  String get authBrandPoint1;

  /// No description provided for @authBrandPoint2.
  ///
  /// In en, this message translates to:
  /// **'Accept booking requests in one place'**
  String get authBrandPoint2;

  /// No description provided for @authBrandPoint3.
  ///
  /// In en, this message translates to:
  /// **'Reply to reviews and grow your rating'**
  String get authBrandPoint3;

  /// No description provided for @authTravelerWebOnly.
  ///
  /// In en, this message translates to:
  /// **'Traveler accounts can only sign in through the mobile app.'**
  String get authTravelerWebOnly;

  /// No description provided for @authHostPending.
  ///
  /// In en, this message translates to:
  /// **'Your host application is waiting for admin approval. You can log in here once it is approved.'**
  String get authHostPending;

  /// No description provided for @authHostRejected.
  ///
  /// In en, this message translates to:
  /// **'Your host application was not approved.'**
  String get authHostRejected;

  /// No description provided for @authHostRejectedReason.
  ///
  /// In en, this message translates to:
  /// **'Your host application was not approved: {reason}'**
  String authHostRejectedReason(Object reason);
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
