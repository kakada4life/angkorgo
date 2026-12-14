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
}
