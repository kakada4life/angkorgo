// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Khmer Central Khmer (`km`).
class AppLocalizationsKm extends AppLocalizations {
  AppLocalizationsKm([String locale = 'km']) : super(locale);

  @override
  String get navHome => 'ទំព័រដើម';

  @override
  String get navSee => 'ទស្សនា';

  @override
  String get navEat => 'ញ៉ាំ';

  @override
  String get navDo => 'លេង';

  @override
  String get navMyTrip => 'ដំណើររបស់ខ្ញុំ';

  @override
  String get homeHeadline => 'ថ្ងៃនេះយើងទៅដើរលេងកន្លែងណា?';

  @override
  String get homeProfileTooltip => 'គណនី និងការកំណត់';

  @override
  String get homeSearchHint => 'ស្វែងរកប្រាសាទ អាហារ សកម្មភាព…';

  @override
  String get homeAiTitle => 'មិនដឹងចាប់ផ្តើមពីណា?';

  @override
  String get homeAiSubtitle => 'ប្រាប់ពីអ្វីដែលអ្នកចង់បាន ហើយឱ្យ AI ស្វែងរកជូន';

  @override
  String get homeFeaturedBadge => 'ពិសេសសប្តាហ៍នេះ';

  @override
  String get homeFeaturedTitle => 'ថ្ងៃរះនៅអង្គរវត្ត';

  @override
  String get homeFeaturedSubtitle =>
      'ទៅមុនមនុស្សច្រើន — ពន្លឺល្អបំផុតគឺមុនថ្ងៃរះ។';

  @override
  String get homeFeaturedButton => 'រៀបចំដំណើរ';

  @override
  String get homePopular => 'ពេញនិយមសប្តាហ៍នេះ';

  @override
  String get homeNearYou => 'នៅជិតអ្នក';

  @override
  String get homeNoPlaces => 'មិនទាន់មានទីកន្លែងនៅឡើយទេ។';

  @override
  String homeLoadError(Object error) {
    return 'មិនអាចផ្ទុកទីកន្លែងបានទេ៖ $error';
  }

  @override
  String get accountSuspendedTitle => 'គណនីត្រូវបានផ្អាក';

  @override
  String get accountSuspendedBody =>
      'អ្នកគ្រប់គ្រងបានផ្អាកគណនីរបស់អ្នក។ អ្នកនៅតែអាចមើលបាន ប៉ុន្តែមិនអាចកក់ ផ្តល់មតិ រាយការណ៍ ឬគ្រប់គ្រងទីកន្លែងបានទេ។ ប្រសិនបើអ្នកគិតថានេះជាកំហុស សូមទាក់ទងក្រុម AngkorGo។';

  @override
  String accountSuspendedReason(Object reason) {
    return 'មូលហេតុ៖ $reason';
  }

  @override
  String get settings => 'ការកំណត់';

  @override
  String get back => 'ត្រឡប់ក្រោយ';

  @override
  String get account => 'គណនី';

  @override
  String get editProfile => 'កែប្រែប្រវត្តិរូប';

  @override
  String get editProfileSubtitle => 'ឈ្មោះ និងលេខទូរស័ព្ទ';

  @override
  String get changePassword => 'ប្តូរពាក្យសម្ងាត់';

  @override
  String get hosting => 'អ្នកផ្តល់សេវា';

  @override
  String get appearance => 'រូបរាង';

  @override
  String get theme => 'ផ្ទៃពណ៌';

  @override
  String get themeSystem => 'តាមប្រព័ន្ធ';

  @override
  String get themeLight => 'ភ្លឺ';

  @override
  String get themeDark => 'ងងឹត';

  @override
  String get language => 'ភាសា';

  @override
  String get about => 'អំពី';

  @override
  String get aboutAngkorGo => 'អំពី AngkorGo';

  @override
  String version(Object version) {
    return 'កំណែ $version';
  }

  @override
  String get aboutLegalese =>
      'កម្មវិធីទេសចរណ៍កម្ពុជា បង្កើតដោយក្រុមនិស្សិតសាកលវិទ្យាល័យ។';

  @override
  String get signOut => 'ចាកចេញ';

  @override
  String get signOutQuestion => 'ចាកចេញពីគណនី?';

  @override
  String get stay => 'នៅបន្ត';

  @override
  String get cancel => 'បោះបង់';

  @override
  String get save => 'រក្សាទុក';

  @override
  String somethingWentWrong(Object error) {
    return 'មានបញ្ហាកើតឡើង៖ $error';
  }

  @override
  String get roleTraveler => 'អ្នកដំណើរ';

  @override
  String get roleHost => 'អ្នកផ្តល់សេវា';

  @override
  String get roleAdmin => 'អ្នកគ្រប់គ្រង';

  @override
  String get fullName => 'ឈ្មោះពេញ';

  @override
  String get phone => 'លេខទូរស័ព្ទ';

  @override
  String get phoneHint => 'លេខទូរស័ព្ទ ឧ. +855 12 000 000';

  @override
  String get profileSaved => 'បានរក្សាទុកប្រវត្តិរូប។';

  @override
  String get newPassword => 'ពាក្យសម្ងាត់ថ្មី';

  @override
  String get repeatNewPassword => 'វាយពាក្យសម្ងាត់ថ្មីម្តងទៀត';

  @override
  String get passwordTooShort => 'ពាក្យសម្ងាត់ត្រូវមានយ៉ាងហោចណាស់ ៦ តួអក្សរ។';

  @override
  String get passwordsDontMatch => 'ពាក្យសម្ងាត់ទាំងពីរមិនដូចគ្នាទេ។';

  @override
  String get passwordChanged => 'បានប្តូរពាក្យសម្ងាត់។';

  @override
  String get becomeHost => 'ក្លាយជាអ្នកផ្តល់សេវា';

  @override
  String get becomeHostIntro =>
      'ដាក់ដំណើរកម្សាន្ត កន្លែងញ៉ាំ ឬសកម្មភាពរបស់អ្នកនៅលើ AngkorGo។ អ្នកគ្រប់គ្រងនឹងពិនិត្យពាក្យស្នើសុំរបស់អ្នក ជាធម្មតាក្នុងរយៈពេលពីរបីថ្ងៃ។';

  @override
  String get becomeHostSubtitle =>
      'ដាក់ដំណើរកម្សាន្ត អាហារ ឬសកម្មភាពផ្ទាល់ខ្លួន';

  @override
  String get businessName => 'ឈ្មោះអាជីវកម្ម';

  @override
  String get contactEmail => 'អ៊ីមែលទំនាក់ទំនង';

  @override
  String get whatDoYouOffer => 'តើអ្នកផ្តល់ជូនអ្វីខ្លះ? (មិនចាំបាច់)';

  @override
  String get sendApplication => 'ផ្ញើពាក្យស្នើសុំ';

  @override
  String get fillBusinessFields =>
      'សូមបំពេញឈ្មោះអាជីវកម្ម លេខទូរស័ព្ទ និងអ៊ីមែល។';

  @override
  String get applicationSent => 'បានផ្ញើពាក្យស្នើសុំ!';

  @override
  String get youreHost => 'អ្នកជាអ្នកផ្តល់សេវា';

  @override
  String get youreHostSubtitle =>
      'គ្រប់គ្រងការផ្សាយនៅលើផ្ទាំងគ្រប់គ្រងតាមវេប (បើកក្នុង Chrome)';

  @override
  String get applicationPending => 'បានផ្ញើពាក្យស្នើសុំធ្វើជាអ្នកផ្តល់សេវា';

  @override
  String get applicationPendingSubtitle => 'កំពុងរង់ចាំអ្នកគ្រប់គ្រងពិនិត្យ';

  @override
  String get notApproved => 'មិនត្រូវបានអនុម័ត';

  @override
  String get tapToApplyAgain => 'ចុចដើម្បីដាក់ពាក្យម្តងទៀត';

  @override
  String get profile => 'ប្រវត្តិរូប';

  @override
  String get hostProfileHint =>
      'អ្នកដំណើរនឹងឃើញឈ្មោះរបស់អ្នកនៅលើការផ្សាយ និងការឆ្លើយតបការវាយតម្លៃ។';

  @override
  String get nameOrBusiness => 'ឈ្មោះ ឬឈ្មោះអាជីវកម្ម';

  @override
  String emailLabel(Object email) {
    return 'អ៊ីមែល៖ $email';
  }

  @override
  String get saveProfile => 'រក្សាទុកប្រវត្តិរូប';

  @override
  String get updatePassword => 'ធ្វើបច្ចុប្បន្នភាពពាក្យសម្ងាត់';

  @override
  String get passwordHelper => 'យ៉ាងហោចណាស់ ៦ តួអក្សរ។';

  @override
  String get passwordUpdated => 'បានធ្វើបច្ចុប្បន្នភាពពាក្យសម្ងាត់។';

  @override
  String get deleteAccount => 'លុបគណនី';

  @override
  String get deleteAccountHint =>
      'លុបគណនី និងការផ្សាយទាំងអស់របស់អ្នកជាអចិន្ត្រៃយ៍។';

  @override
  String get deleteMyAccount => 'លុបគណនីរបស់ខ្ញុំ';

  @override
  String get deleteAccountQuestion => 'លុបគណនីរបស់អ្នក?';

  @override
  String get deleteAccountWarning =>
      'ប្រវត្តិរូប ការផ្សាយទាំងអស់ រូបថត ការកក់ និងការវាយតម្លៃរបស់អ្នកនឹងត្រូវលុបជារៀងរហូត។ មិនអាចត្រឡប់វិញបានទេ។';

  @override
  String get typeDeleteToConfirm => 'វាយ DELETE ដើម្បីបញ្ជាក់';

  @override
  String get deleteForever => 'លុបជារៀងរហូត';

  @override
  String dashServerError(Object status) {
    return 'កំហុសម៉ាស៊ីនមេ ($status)។ សូមព្យាយាមម្ដងទៀត។';
  }

  @override
  String get tryAgain => 'ព្យាយាមម្ដងទៀត';

  @override
  String get refresh => 'ផ្ទុកឡើងវិញ';

  @override
  String get seeAll => 'មើលទាំងអស់';

  @override
  String get edit => 'កែ';

  @override
  String get delete => 'លុប';

  @override
  String get dashCouldNotLoadPage => 'មិនអាចផ្ទុកទំព័រនេះបានទេ';

  @override
  String get reasonRequired => 'មូលហេតុ (ត្រូវការ)';

  @override
  String get noteOptional => 'កំណត់ចំណាំ (ស្រេចចិត្ត)';

  @override
  String get statusLive => 'កំពុងបង្ហាញ';

  @override
  String get statusAccepted => 'បានទទួល';

  @override
  String get statusPending => 'កំពុងរង់ចាំ';

  @override
  String get statusRejected => 'មិនអនុម័ត';

  @override
  String get statusDeclined => 'បានបដិសេធ';

  @override
  String get statusSuspended => 'បានផ្អាក';

  @override
  String get statusCancelled => 'បានបោះបង់';

  @override
  String get statusCompleted => 'បានបញ្ចប់';

  @override
  String get statusEarned => 'បានរកបាន';

  @override
  String get statusComingUp => 'នឹងមកដល់';

  @override
  String peopleCount(int count) {
    return '$count នាក់';
  }

  @override
  String bookingCount(int count) {
    return 'ការកក់ $count';
  }

  @override
  String photoCount(int count) {
    return 'រូបថត $count';
  }

  @override
  String reviewCount(int count) {
    return 'ការវាយតម្លៃ $count';
  }

  @override
  String get moodCity => 'ទីក្រុង';

  @override
  String get moodMountain => 'ភ្នំ';

  @override
  String get moodSea => 'មាត់សមុទ្រ';

  @override
  String get moodCountryside => 'ជនបទ';

  @override
  String get reasonFake => 'ក្លែងក្លាយ ឬមិនពិត';

  @override
  String get reasonOffensive => 'ប្រមាថ';

  @override
  String get reasonSpam => 'សារឥតបានការ';

  @override
  String get reasonScam => 'ការបោកប្រាស់';

  @override
  String get reasonUnsafe => 'មិនមានសុវត្ថិភាព';

  @override
  String get reasonWrongInfo => 'ព័ត៌មានខុស';

  @override
  String get reasonBadTreatment => 'ម្ចាស់ផ្ទះប្រព្រឹត្តមិនល្អ';

  @override
  String get reasonOther => 'ផ្សេងៗ';

  @override
  String get hostDashboard => 'ផ្ទាំងគ្រប់គ្រងម្ចាស់ផ្ទះ';

  @override
  String get hostMyListings => 'បញ្ជីរបស់ខ្ញុំ';

  @override
  String get hostNewListing => 'បញ្ជីថ្មី';

  @override
  String get hostEditListing => 'កែបញ្ជី';

  @override
  String get hostBookingRequests => 'សំណើកក់';

  @override
  String get hostReviews => 'ការវាយតម្លៃ';

  @override
  String get hostEarnings => 'ចំណូល';

  @override
  String get hostGoodMorning => 'អរុណសួស្ដី';

  @override
  String get hostGoodAfternoon => 'ទិវាសួស្ដី';

  @override
  String get hostGoodEvening => 'សាយ័ណ្ហសួស្ដី';

  @override
  String get hostHomeSubtitle =>
      'នេះជាអ្វីដែលកំពុងកើតឡើងជាមួយបញ្ជីរបស់អ្នកថ្ងៃនេះ។';

  @override
  String get hostCouldNotLoadDashboard =>
      'មិនអាចផ្ទុកផ្ទាំងគ្រប់គ្រងរបស់អ្នកបានទេ';

  @override
  String get hostLiveListings => 'បញ្ជីកំពុងបង្ហាញ';

  @override
  String hostWaitingApproval(int count) {
    return '$count កំពុងរង់ចាំការអនុម័ត';
  }

  @override
  String get hostNewBookingRequests => 'សំណើកក់ថ្មី';

  @override
  String get hostAverageRating => 'ការវាយតម្លៃមធ្យម';

  @override
  String get hostEstimatedEarnings => 'ចំណូលប៉ាន់ស្មាន';

  @override
  String get hostFromFinishedTrips => 'ពីដំណើរដែលបានបញ្ចប់';

  @override
  String get hostNoNewRequests => 'គ្មានសំណើថ្មី';

  @override
  String get hostAllCaughtUp => 'អ្នកបានមើលទាំងអស់ហើយ។';

  @override
  String get hostLatestReviews => 'ការវាយតម្លៃចុងក្រោយ';

  @override
  String get hostNoReviewsYet => 'មិនទាន់មានការវាយតម្លៃ';

  @override
  String get hostReviewsWillShow => 'ការវាយតម្លៃពីអ្នកដំណើរនឹងបង្ហាញនៅទីនេះ។';

  @override
  String get hostNeedsAttention => 'ត្រូវការការយកចិត្តទុកដាក់របស់អ្នក';

  @override
  String hostListingNotApproved(Object name) {
    return '“$name” មិនត្រូវបានអនុម័តទេ';
  }

  @override
  String hostListingNotApprovedReason(Object name, Object reason) {
    return '“$name” មិនត្រូវបានអនុម័តទេ៖ $reason';
  }

  @override
  String get hostFixAndResend => 'កែ ហើយផ្ញើម្ដងទៀត';

  @override
  String get hostBookingsSubtitle =>
      'ទទួល ឬបដិសេធ។ បន្ទាប់ពីទទួល សូមទាក់ទងអ្នកដំណើរតាមទូរស័ព្ទ — ការបង់ប្រាក់ធ្វើឡើងដោយផ្ទាល់រវាងអ្នកទាំងពីរ។';

  @override
  String get hostFilterNew => 'ថ្មី';

  @override
  String get hostFilterUpcoming => 'ខាងមុខ';

  @override
  String get hostFilterPast => 'កន្លងហើយ និងបិទ';

  @override
  String get hostCouldNotLoadBookings => 'មិនអាចផ្ទុកការកក់បានទេ';

  @override
  String get hostNoUpcomingBookings => 'គ្មានការកក់ខាងមុខ';

  @override
  String get hostNothingHereYet => 'មិនទាន់មានអ្វីនៅទីនេះទេ';

  @override
  String get hostBookingAccepted => 'បានទទួលការកក់។ សូមទាក់ទងអ្នកដំណើរ។';

  @override
  String get hostDeclineQuestion => 'បដិសេធសំណើនេះ?';

  @override
  String get hostDeclineReasonLabel => 'មូលហេតុ (អ្នកដំណើរនឹងឃើញ)';

  @override
  String get hostDeclineReasonHint => 'ឧ. ថ្ងៃនោះពេញហើយ';

  @override
  String get hostDecline => 'បដិសេធ';

  @override
  String get hostAccept => 'ទទួល';

  @override
  String get hostRequestDeclined => 'បានបដិសេធសំណើ។';

  @override
  String get hostListingFallback => 'បញ្ជី';

  @override
  String hostYourReason(Object reason) {
    return 'មូលហេតុរបស់អ្នក៖ $reason';
  }

  @override
  String hostDeleteListingQuestion(Object name) {
    return 'លុប “$name”?';
  }

  @override
  String get hostDeleteListingWarning =>
      'វានឹងលុបបញ្ជី រូបថត ការកក់ និងការវាយតម្លៃរបស់វា។ មិនអាចត្រឡប់វិញបានទេ។';

  @override
  String get hostKeepIt => 'រក្សាទុក';

  @override
  String get hostListingDeleted => 'បានលុបបញ្ជី។';

  @override
  String get hostListingsSubtitle =>
      'បញ្ជីថ្មី និងបញ្ជីដែលបានកែ ត្រូវបានអ្នកគ្រប់គ្រងពិនិត្យ មុនពេលអ្នកដំណើរអាចមើលឃើញ។';

  @override
  String get hostCouldNotLoadListings => 'មិនអាចផ្ទុកបញ្ជីរបស់អ្នកបានទេ';

  @override
  String get hostNoListingsYet => 'មិនទាន់មានបញ្ជី';

  @override
  String get hostNoListingsYetMessage =>
      'បន្ថែមដំណើរកម្សាន្ត ភោជនីយដ្ឋាន ឬសកម្មភាពដំបូងរបស់អ្នក។ វានឹងបង្ហាញនៅពេលអ្នកគ្រប់គ្រងអនុម័ត។';

  @override
  String get hostCreateListing => 'បង្កើតបញ្ជី';

  @override
  String get hostNoListingsMatch => 'គ្មានបញ្ជីត្រូវគ្នា';

  @override
  String hostFilterAll(int count) {
    return 'ទាំងអស់ ($count)';
  }

  @override
  String hostFilterLive(int count) {
    return 'កំពុងបង្ហាញ ($count)';
  }

  @override
  String hostFilterPending(int count) {
    return 'កំពុងរង់ចាំ ($count)';
  }

  @override
  String hostFilterRejected(int count) {
    return 'មិនអនុម័ត ($count)';
  }

  @override
  String hostFilterSuspended(int count) {
    return 'បានផ្អាក ($count)';
  }

  @override
  String get hostSearchListings => 'ស្វែងរកបញ្ជីរបស់ខ្ញុំ';

  @override
  String get hostNoPrice => 'គ្មានតម្លៃ';

  @override
  String hostPerPerson(Object price) {
    return '$price / នាក់';
  }

  @override
  String get hostBookable => 'អាចកក់បាន';

  @override
  String get hostNotBookable => 'មិនអាចកក់បាន';

  @override
  String hostAdminNote(Object reason) {
    return 'អ្នកគ្រប់គ្រង៖ $reason';
  }

  @override
  String get hostEarningsSubtitle =>
      'ការប៉ាន់ស្មានពីដំណើរដែលបានបញ្ចប់របស់អ្នក។';

  @override
  String get hostCouldNotLoadEarnings => 'មិនអាចផ្ទុកចំណូលបានទេ';

  @override
  String get hostEarnedSoFar => 'ចំណូលរហូតមកដល់ពេលនេះ';

  @override
  String hostFinishedTrips(int count) {
    return 'ដំណើរបានបញ្ចប់ $count';
  }

  @override
  String get hostComingUp => 'នឹងមកដល់';

  @override
  String hostAcceptedNotFinished(int count) {
    return 'បានទទួល $count មិនទាន់បញ្ចប់';
  }

  @override
  String get hostThisMonth => 'ខែនេះ';

  @override
  String get hostGuestsHosted => 'ភ្ញៀវដែលបានទទួល';

  @override
  String get hostLast6Months => '៦ ខែចុងក្រោយ';

  @override
  String get hostByListing => 'តាមបញ្ជី';

  @override
  String get hostNoFinishedTrips => 'មិនទាន់មានដំណើរបានបញ្ចប់';

  @override
  String get hostNoFinishedTripsMessage =>
      'ចំណូលនឹងបង្ហាញនៅទីនេះ នៅពេលដំណើរបានបញ្ចប់។';

  @override
  String get hostMoneyPerBooking => 'ប្រាក់តាមការកក់នីមួយៗ';

  @override
  String get hostNoAcceptedBookings => 'មិនទាន់មានការកក់ដែលបានទទួល';

  @override
  String get hostNoAcceptedBookingsMessage =>
      'ទទួលសំណើកក់ ហើយវានឹងបង្ហាញនៅទីនេះ។';

  @override
  String get hostNoPriceSet => 'មិនបានកំណត់តម្លៃ';

  @override
  String hostNoPriceWarning(int count) {
    return 'ការកក់ $count ត្រូវបានគិតជា \$0 ព្រោះបញ្ជីគ្មានតម្លៃ។ បើក បញ្ជី → កែ ហើយបំពេញ \"តម្លៃក្នុងម្នាក់\" (បញ្ជីនឹងត្រឡប់ទៅឱ្យអ្នកគ្រប់គ្រងពិនិត្យវិញ)។';
  }

  @override
  String get hostPaymentInfo =>
      'អ្នកដំណើរបង់ប្រាក់ឱ្យអ្នកដោយផ្ទាល់ — AngkorGo មិនទាន់គ្រប់គ្រងប្រាក់ទេ ដូច្នេះគ្មានការទូទាត់ ហើយយើងមិនដែលសុំព័ត៌មានធនាគារទេ។ ការទូទាត់ក្នុងកម្មវិធីគ្រោងសម្រាប់កំណែទី ២។';

  @override
  String get hostReviewsSubtitle =>
      'អរគុណអ្នកដំណើរ និងឆ្លើយសំណួរ — ការឆ្លើយតបគឺជាសាធារណៈ។';

  @override
  String get hostCouldNotLoadReviews => 'មិនអាចផ្ទុកការវាយតម្លៃបានទេ';

  @override
  String get hostNoReviewsYetMessage =>
      'នៅពេលអ្នកដំណើរវាយតម្លៃបញ្ជីរបស់អ្នក វានឹងបង្ហាញនៅទីនេះ។';

  @override
  String hostNeedsReply(int count) {
    return 'ត្រូវការឆ្លើយតប ($count)';
  }

  @override
  String get hostNoReviewsMatch => 'គ្មានការវាយតម្លៃត្រូវនឹងតម្រងទាំងនេះ';

  @override
  String hostVerifiedCount(int count) {
    return '$count បានផ្ទៀងផ្ទាត់';
  }

  @override
  String get hostReplyRemoved => 'បានលុបការឆ្លើយតប។';

  @override
  String get hostReplyPosted => 'បានបង្ហោះការឆ្លើយតប។';

  @override
  String get hostReportReview => 'រាយការណ៍ការវាយតម្លៃនេះ';

  @override
  String get hostReportReviewInfo =>
      'អ្នកគ្រប់គ្រងនឹងពិនិត្យវា។ ប្រសិនបើរបាយការណ៍ត្រឹមត្រូវ ការវាយតម្លៃនឹងត្រូវលុប។ ម្ចាស់ផ្ទះអាចមានរបាយការណ៍បើកចំហ ៣ ក្នុងពេលតែមួយ។';

  @override
  String get reason => 'មូលហេតុ';

  @override
  String get hostExplainWrong => 'ពន្យល់ថាមានអ្វីខុស';

  @override
  String get hostAtLeast20 => 'យ៉ាងហោចណាស់ ២០ តួអក្សរ។';

  @override
  String get hostSendReport => 'ផ្ញើរបាយការណ៍';

  @override
  String get hostReportSent => 'បានផ្ញើរបាយការណ៍ទៅអ្នកគ្រប់គ្រង។';

  @override
  String get hostVerifiedVisit => '✓ ការមកលេងបានផ្ទៀងផ្ទាត់';

  @override
  String get hostYourReply => 'ការឆ្លើយតបរបស់អ្នក';

  @override
  String get hostYourPublicReply => 'ការឆ្លើយតបជាសាធារណៈរបស់អ្នក';

  @override
  String get hostReplyHint => 'សូមអរគុណដែលបានមកលេង…';

  @override
  String get hostPostReply => 'បង្ហោះការឆ្លើយតប';

  @override
  String get hostRemoveReply => 'លុបការឆ្លើយតប';

  @override
  String get hostReply => 'ឆ្លើយតប';

  @override
  String get hostEditReply => 'កែការឆ្លើយតប';

  @override
  String get hostReport => 'រាយការណ៍';

  @override
  String hostBadFileType(Object file) {
    return '$file៖ សូមប្រើ JPG, PNG ឬ WEBP។';
  }

  @override
  String hostFileTooBig(Object file) {
    return '$file ធំជាង 5 MB។';
  }

  @override
  String get hostNeedName => 'សូមដាក់ឈ្មោះឱ្យបញ្ជីរបស់អ្នក។';

  @override
  String get hostPriceNumber => 'តម្លៃត្រូវតែជាលេខ ឧ. 18 ឬ 12.50';

  @override
  String get hostPriceRequired =>
      'សូមកំណត់តម្លៃក្នុងម្នាក់។ វាត្រូវការ នៅពេលអ្នកដំណើរអាចកក់បញ្ជីនេះ។';

  @override
  String get hostMaxPeopleRange => 'ចំនួនមនុស្សអតិបរមាត្រូវនៅចន្លោះ 1 និង 100។';

  @override
  String get hostLatLngError =>
      'បញ្ចូលទាំងរយៈទទឹង និងរយៈបណ្ដោយជាលេខ (ឬទុកទាំងពីរទទេ)។';

  @override
  String get hostSavedNeedsReview =>
      'បានរក្សាទុក។ ការផ្លាស់ប្ដូរព័ត៌មានសំខាន់ៗ ត្រូវបានអ្នកគ្រប់គ្រងពិនិត្យជាមុនសិន។';

  @override
  String get hostSentForApproval => 'បានផ្ញើបញ្ជីដើម្បីអនុម័ត!';

  @override
  String hostStatusLine(Object status) {
    return 'ស្ថានភាព៖ $status';
  }

  @override
  String get hostNewListingSubtitle =>
      'ប្រាប់អ្នកដំណើរពីអ្វីដែលធ្វើឱ្យកន្លែងរបស់អ្នកពិសេស។';

  @override
  String get hostSaveChanges => 'រក្សាទុកការផ្លាស់ប្ដូរ';

  @override
  String get hostSendForApproval => 'ផ្ញើដើម្បីអនុម័ត';

  @override
  String get hostLiveEditNote =>
      'បញ្ជីនេះកំពុងបង្ហាញ។ ការប្ដូរឈ្មោះ ការពិពណ៌នា រូបថត ប្រភេទ អារម្មណ៍ ឬតម្លៃ នឹងលាក់វារហូតដល់អ្នកគ្រប់គ្រងអនុម័តម្ដងទៀត។ ម៉ោង ទំនាក់ទំនង ការកក់ និងទីតាំង នឹងធ្វើបច្ចុប្បន្នភាពភ្លាមៗ។';

  @override
  String get hostBasics => 'ព័ត៌មានមូលដ្ឋាន';

  @override
  String get hostListingName => 'ឈ្មោះបញ្ជី';

  @override
  String get hostListingNameHint => 'ឧ. ជិះទូកមើលថ្ងៃលិចទន្លេសាប';

  @override
  String get hostCategory => 'ប្រភេទ';

  @override
  String get hostCatSee => 'មើល — ទេសភាព និងកន្លែងល្បី';

  @override
  String get hostCatEat => 'ញ៉ាំ — អាហារ និងភេសជ្ជៈ';

  @override
  String get hostCatDo => 'ធ្វើ — ដំណើរកម្សាន្ត និងសកម្មភាព';

  @override
  String get hostMood => 'អារម្មណ៍';

  @override
  String get hostNoMood => 'គ្មានអារម្មណ៍';

  @override
  String get hostDescription => 'ការពិពណ៌នា';

  @override
  String get hostDescriptionHint =>
      'តើអ្នកដំណើរនឹងមើល ញ៉ាំ ឬធ្វើអ្វី? តើពួកគេគួរយកអ្វីមក?';

  @override
  String get hostPriceAndBooking => 'តម្លៃ និងការកក់';

  @override
  String get hostPriceLabel => 'តម្លៃក្នុងម្នាក់ (USD)';

  @override
  String get hostPriceRequiredHelper => 'ត្រូវការ នៅពេលអ្នកដំណើរអាចកក់។';

  @override
  String get hostLeaveEmptyIfFree => 'ទុកទទេ ប្រសិនបើឥតគិតថ្លៃ។';

  @override
  String get hostOpeningHours => 'ម៉ោងបើក';

  @override
  String get hostOpeningHoursHint => 'ឧ. រៀងរាល់ថ្ងៃ ៣–៧ ល្ងាច';

  @override
  String get hostCanBook => 'អ្នកដំណើរអាចផ្ញើសំណើកក់';

  @override
  String get hostCanBookSubtitle =>
      'អ្នកទទួល ឬបដិសេធសំណើនីមួយៗ។ គ្មានការបង់ប្រាក់ក្នុងកម្មវិធីទេ។';

  @override
  String get hostMaxPeople => 'ចំនួនមនុស្សអតិបរមាក្នុងការកក់មួយ';

  @override
  String get hostContactLocation => 'ទំនាក់ទំនង និងទីតាំង';

  @override
  String get hostContactPhone => 'ទូរស័ព្ទទំនាក់ទំនង';

  @override
  String get hostLatitude => 'រយៈទទឹង';

  @override
  String get hostLongitude => 'រយៈបណ្ដោយ';

  @override
  String get hostMapsTip =>
      'គន្លឹះ៖ នៅក្នុង Google Maps ចុចកណ្ដុរស្ដាំលើកន្លែងរបស់អ្នក ហើយចុចលើលេខដើម្បីចម្លង។';

  @override
  String get hostPhotos => 'រូបថត';

  @override
  String get hostAdd => 'បន្ថែម';

  @override
  String get hostClickToAddPhotos => 'ចុចដើម្បីបន្ថែមរូបថត';

  @override
  String get hostPhotoRules => 'JPG, PNG ឬ WEBP · អតិបរមា 5 MB ក្នុងមួយ';

  @override
  String get hostNewPhoto => 'ថ្មី';

  @override
  String get hostPreview => 'មើលជាមុន';

  @override
  String get hostWhatNext =>
      'អ្វីដែលនឹងកើតឡើងបន្ទាប់៖ អ្នកគ្រប់គ្រងពិនិត្យបញ្ជីរបស់អ្នក ជាធម្មតាក្នុងរយៈពេលមួយថ្ងៃ។ អ្នកនឹងឃើញវាជា “កំពុងបង្ហាញ” នៅក្នុង បញ្ជីរបស់ខ្ញុំ នៅពេលបានអនុម័ត។';

  @override
  String get hostPreviewName => 'ឈ្មោះបញ្ជីរបស់អ្នក';

  @override
  String get hostPreviewDesc => 'ការពិពណ៌នារបស់អ្នកនឹងបង្ហាញនៅទីនេះ។';

  @override
  String hostFromPrice(Object price) {
    return 'ចាប់ពី $price / នាក់';
  }

  @override
  String get adminConsole => 'ផ្ទាំងគ្រប់គ្រងអ្នកគ្រប់គ្រង';

  @override
  String get adminOverview => 'ទិដ្ឋភាពទូទៅ';

  @override
  String get adminHosts => 'ម្ចាស់ផ្ទះ';

  @override
  String get adminAllListings => 'បញ្ជីទាំងអស់';

  @override
  String get adminReports => 'របាយការណ៍';

  @override
  String get adminUsers => 'អ្នកប្រើប្រាស់';

  @override
  String get adminActionLog => 'កំណត់ហេតុសកម្មភាព';

  @override
  String get adminOverviewSubtitle =>
      'រក្សា AngkorGo ឱ្យមានសុវត្ថិភាព និងទាន់សម័យ។';

  @override
  String get adminHostApplications => 'ពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះ';

  @override
  String get adminWaitingDecision => 'កំពុងរង់ចាំការសម្រេច';

  @override
  String get adminListingsToReview => 'បញ្ជីត្រូវពិនិត្យ';

  @override
  String get adminNewOrEdited => 'ថ្មី ឬបានកែ';

  @override
  String get adminOpenReports => 'របាយការណ៍បើកចំហ';

  @override
  String get adminReviewsAndPlaces => 'ការវាយតម្លៃ និងកន្លែង';

  @override
  String adminUserCounts(int travelers, int hosts) {
    return 'អ្នកដំណើរ $travelers · ម្ចាស់ផ្ទះ $hosts';
  }

  @override
  String adminSuspendedCount(int count) {
    return 'បានផ្អាក $count';
  }

  @override
  String get adminToDo => 'ត្រូវធ្វើ';

  @override
  String get adminAllClear => 'គ្មានអ្វីត្រូវធ្វើ!';

  @override
  String get adminNothingWaiting => 'គ្មានអ្វីកំពុងរង់ចាំការសម្រេចទេ។';

  @override
  String adminTodoHostApplication(Object name) {
    return 'ពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះ៖ $name';
  }

  @override
  String adminApplied(Object date) {
    return 'បានដាក់ពាក្យ $date';
  }

  @override
  String adminTodoListing(Object name) {
    return 'បញ្ជី៖ $name';
  }

  @override
  String adminByHost(Object name) {
    return 'ដោយ $name';
  }

  @override
  String get adminUnknownHost => 'ម្ចាស់ផ្ទះមិនស្គាល់';

  @override
  String adminTodoReport(Object type, Object reason) {
    return 'របាយការណ៍លើ$type៖ $reason';
  }

  @override
  String adminFromUser(Object name) {
    return 'ពី $name';
  }

  @override
  String get adminAUser => 'អ្នកប្រើម្នាក់';

  @override
  String get adminTargetReview => 'ការវាយតម្លៃ';

  @override
  String get adminTargetPlace => 'បញ្ជី';

  @override
  String get adminTargetHostApplication => 'ពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះ';

  @override
  String get adminTargetUser => 'អ្នកប្រើ';

  @override
  String get adminRecentDecisions => 'ការសម្រេចថ្មីៗ';

  @override
  String get adminFullLog => 'កំណត់ហេតុពេញ';

  @override
  String get adminNoDecisions => 'មិនទាន់មានការសម្រេច';

  @override
  String get adminDefaultName => 'អ្នកគ្រប់គ្រង';

  @override
  String get adminDefaultUser => 'អ្នកប្រើ';

  @override
  String get actionApproveHost => 'បានអនុម័តម្ចាស់ផ្ទះ';

  @override
  String get actionRejectHost => 'បានបដិសេធម្ចាស់ផ្ទះ';

  @override
  String get actionSuspendUser => 'បានផ្អាកអ្នកប្រើ';

  @override
  String get actionUnsuspendUser => 'បានស្ដារអ្នកប្រើ';

  @override
  String get actionUpholdReport => 'បានគាំទ្ររបាយការណ៍';

  @override
  String get actionRejectReport => 'បានបដិសេធរបាយការណ៍';

  @override
  String get actionPlaceApproved => 'បានអនុម័តបញ្ជី';

  @override
  String get actionPlaceRejected => 'បានបដិសេធបញ្ជី';

  @override
  String get actionPlaceSuspended => 'បានផ្អាកបញ្ជី';

  @override
  String get actionPlacePending => 'បញ្ជីត្រឡប់ទៅពិនិត្យវិញ';

  @override
  String get adminHostsSubtitle =>
      'អ្នកដំណើរដាក់ពាក្យធ្វើជាម្ចាស់ផ្ទះ។ ការអនុម័តអនុញ្ញាតឱ្យពួកគេបង្កើតបញ្ជី។';

  @override
  String get adminTabWaiting => 'កំពុងរង់ចាំ';

  @override
  String get adminTabApproved => 'បានអនុម័ត';

  @override
  String get adminTabRejected => 'បានបដិសេធ';

  @override
  String get adminTabAllHosts => 'ម្ចាស់ផ្ទះទាំងអស់';

  @override
  String get adminNoApplications => 'គ្មានពាក្យស្នើសុំកំពុងរង់ចាំ';

  @override
  String get adminNoHosts => 'មិនទាន់មានម្ចាស់ផ្ទះ';

  @override
  String adminRejectQuestion(Object name) {
    return 'បដិសេធ $name?';
  }

  @override
  String get adminRejectApplicationMessage =>
      'អ្នកដាក់ពាក្យនឹងឃើញមូលហេតុនេះ ហើយអាចដាក់ពាក្យម្ដងទៀត។';

  @override
  String get adminRejectApplicationHint => 'ឧ. សូមបន្ថែមលេខទូរស័ព្ទពិតប្រាកដ';

  @override
  String get adminReject => 'បដិសេធ';

  @override
  String get adminApprove => 'អនុម័ត';

  @override
  String get adminApproveNow => 'អនុម័តឥឡូវ';

  @override
  String get adminSuspend => 'ផ្អាក';

  @override
  String get adminRestore => 'ស្ដារ';

  @override
  String adminNowHost(Object name) {
    return '$name ឥឡូវជាម្ចាស់ផ្ទះហើយ។';
  }

  @override
  String get adminApplicationRejected => 'បានបដិសេធពាក្យស្នើសុំ។';

  @override
  String adminSuspendQuestion(Object name) {
    return 'ផ្អាក $name?';
  }

  @override
  String get adminThisHost => 'ម្ចាស់ផ្ទះនេះ';

  @override
  String get adminThisUser => 'អ្នកប្រើនេះ';

  @override
  String get adminSuspendHostMessage =>
      'បញ្ជីរបស់ពួកគេនឹងត្រូវលាក់ពីអ្នកដំណើរ ហើយពួកគេមិនអាចកក់ វាយតម្លៃ ឬរាយការណ៍បានទៀតទេ។';

  @override
  String get adminHostRestored => 'បានស្ដារម្ចាស់ផ្ទះ។';

  @override
  String get adminHostSuspended => 'បានផ្អាកម្ចាស់ផ្ទះ។';

  @override
  String adminJoined(Object date) {
    return 'បានចូលរួម $date';
  }

  @override
  String adminApplicant(Object name) {
    return 'អ្នកដាក់ពាក្យ៖ $name';
  }

  @override
  String get adminUnknown => 'មិនស្គាល់';

  @override
  String get adminSuspendedTag => '(បានផ្អាក)';

  @override
  String adminReasonLine(Object reason) {
    return 'មូលហេតុ៖ $reason';
  }

  @override
  String get adminListingsSubtitle =>
      'ពិនិត្យបញ្ជីថ្មី និងបញ្ជីដែលបានកែ មុនពេលអ្នកដំណើរមើលឃើញ។';

  @override
  String get adminTabToReview => 'ត្រូវពិនិត្យ';

  @override
  String get adminSearchNameOrHost => 'ស្វែងរកឈ្មោះ ឬម្ចាស់ផ្ទះ';

  @override
  String get adminNothingToReview => 'គ្មានអ្វីត្រូវពិនិត្យ';

  @override
  String get adminNiceWork => 'ល្អណាស់!';

  @override
  String get adminNoListingsHere => 'គ្មានបញ្ជីនៅទីនេះ';

  @override
  String get adminRejectListingMessage =>
      'ម្ចាស់ផ្ទះនឹងឃើញមូលហេតុនេះ ហើយអាចកែបញ្ជីបាន។';

  @override
  String get adminSuspendListingMessage =>
      'បញ្ជីនឹងត្រូវលាក់ពីអ្នកដំណើរភ្លាមៗ។';

  @override
  String get adminRejectListingHint => 'ឧ. រូបថតព្រិល សូមបន្ថែមរូបច្បាស់ជាងនេះ';

  @override
  String get adminSuspendListingHint =>
      'ឧ. មានរបាយការណ៍ច្រើនអំពីទូកគ្មានសុវត្ថិភាព';

  @override
  String adminListingLive(Object name) {
    return '“$name” កំពុងបង្ហាញហើយ។';
  }

  @override
  String get adminListingRejected => 'បានបដិសេធបញ្ជី។';

  @override
  String get adminListingSuspended => 'បានផ្អាកបញ្ជី។';

  @override
  String adminHostLine(Object name) {
    return 'ម្ចាស់ផ្ទះ៖ $name';
  }

  @override
  String get adminNone => 'គ្មាន';

  @override
  String adminBookableMax(int count) {
    return 'អាចកក់បាន (អតិបរមា $count)';
  }

  @override
  String get adminCheckMaps => 'ពិនិត្យលើ Google Maps';

  @override
  String adminLastReason(Object reason) {
    return 'មូលហេតុចុងក្រោយ៖ $reason';
  }

  @override
  String get adminNoPhotos => 'គ្មានរូបថត';

  @override
  String get adminReportsSubtitle =>
      'ពិនិត្យអ្វីដែលអ្នកដំណើរ និងម្ចាស់ផ្ទះបានរាយការណ៍។ មើលប្រវត្តិរបស់អ្នករាយការណ៍ មុនពេលសម្រេច។';

  @override
  String get adminTabOpen => 'បើកចំហ';

  @override
  String get adminTabUpheld => 'បានគាំទ្រ';

  @override
  String get adminNoOpenReports => 'គ្មានរបាយការណ៍បើកចំហ';

  @override
  String get adminCommunityGood => 'សហគមន៍កំពុងប្រព្រឹត្តល្អ!';

  @override
  String get adminNothingHere => 'គ្មានអ្វីនៅទីនេះ';

  @override
  String get adminUpholdDeleteQuestion => 'គាំទ្រ ហើយលុបការវាយតម្លៃ?';

  @override
  String get adminUpholdQuestion => 'គាំទ្ររបាយការណ៍នេះ?';

  @override
  String get adminRejectReportQuestion => 'បដិសេធរបាយការណ៍នេះ?';

  @override
  String get adminUpholdReviewMessage =>
      'ការវាយតម្លៃនឹងត្រូវលុប ហើយរបាយការណ៍បើកចំហផ្សេងទៀតលើវានឹងត្រូវបិទ។';

  @override
  String get adminUpholdPlaceMessage =>
      'បន្ទាប់ពីនេះ ផ្អាកបញ្ជី ឬម្ចាស់ផ្ទះរបស់វា ប្រសិនបើចាំបាច់។';

  @override
  String get adminRejectReportMessage =>
      'គ្មានអ្វីផ្លាស់ប្ដូរសម្រាប់ខ្លឹមសារដែលត្រូវបានរាយការណ៍ទេ។';

  @override
  String get adminUphold => 'គាំទ្រ';

  @override
  String get adminUpholdDelete => 'គាំទ្រ និងលុបការវាយតម្លៃ';

  @override
  String get adminRejectReport => 'បដិសេធរបាយការណ៍';

  @override
  String get adminReportUpheld => 'របាយការណ៍ត្រូវបានគាំទ្រ។';

  @override
  String get adminReportRejected => 'បានបដិសេធរបាយការណ៍។';

  @override
  String get adminSuspendListingQuestion => 'ផ្អាកបញ្ជីនេះ?';

  @override
  String get adminHiddenRightAway => 'វានឹងត្រូវលាក់ពីអ្នកដំណើរភ្លាមៗ។';

  @override
  String adminOnTarget(Object type, Object date) {
    return 'លើ$type · $date';
  }

  @override
  String adminReportedBy(Object name, Object role) {
    return 'រាយការណ៍ដោយ $name ($role)';
  }

  @override
  String get adminLoadingTrackRecord => 'កំពុងផ្ទុកប្រវត្តិ…';

  @override
  String adminTrackRecord(int sent, int upheld, int rejected) {
    return 'បានផ្ញើរបាយការណ៍ $sent · គាំទ្រ $upheld · បដិសេធ $rejected';
  }

  @override
  String adminRightRate(int rate) {
    return '$rate% ត្រឹមត្រូវ';
  }

  @override
  String adminNoteLine(Object note) {
    return 'កំណត់ចំណាំអ្នកគ្រប់គ្រង៖ $note';
  }

  @override
  String get adminReviewGone => 'ការវាយតម្លៃនេះលែងមានទៀតហើយ (បានលុប)។';

  @override
  String get adminListingGone => 'បញ្ជីនេះលែងមានទៀតហើយ។';

  @override
  String adminOnPlace(Object name) {
    return 'លើ $name';
  }

  @override
  String get adminAListing => 'បញ្ជីមួយ';

  @override
  String get adminVerifiedVisitTag => 'ការមកលេងបានផ្ទៀងផ្ទាត់';

  @override
  String get adminNoText => '(គ្មានអត្ថបទ)';

  @override
  String get adminSuspendListing => 'ផ្អាកបញ្ជី';

  @override
  String get adminUsersSubtitle => 'អ្នកទាំងអស់ដែលមានគណនី AngkorGo។';

  @override
  String get adminSearchNameOrPhone => 'ស្វែងរកឈ្មោះ ឬទូរស័ព្ទ';

  @override
  String get adminFilterAll => 'ទាំងអស់';

  @override
  String get adminFilterTravelers => 'អ្នកដំណើរ';

  @override
  String get adminFilterHosts => 'ម្ចាស់ផ្ទះ';

  @override
  String get adminFilterAdmins => 'អ្នកគ្រប់គ្រង';

  @override
  String get adminSuspendedOnly => 'តែអ្នកដែលបានផ្អាក';

  @override
  String get adminNoUsersMatch => 'គ្មានអ្នកប្រើត្រូវគ្នា';

  @override
  String get adminSuspendUserMessage =>
      'ពួកគេមិនអាចកក់ វាយតម្លៃ ឬរាយការណ៍បានទៀតទេ។ ប្រសិនបើជាម្ចាស់ផ្ទះ បញ្ជីរបស់ពួកគេនឹងត្រូវលាក់។';

  @override
  String get adminUserRestored => 'បានស្ដារអ្នកប្រើ។';

  @override
  String get adminUserSuspended => 'បានផ្អាកអ្នកប្រើ។';

  @override
  String get adminNoName => 'គ្មានឈ្មោះ';

  @override
  String adminYou(Object name) {
    return '$name (អ្នក)';
  }

  @override
  String get adminLogSubtitle =>
      'ការសម្រេចចុងក្រោយ ២០០ របស់អ្នកគ្រប់គ្រង។ មិនអាចកែអ្វីនៅទីនេះបានទេ។';

  @override
  String get adminLogFilterReviewReports => 'របាយការណ៍ការវាយតម្លៃ';

  @override
  String get adminLogFilterListings => 'បញ្ជី';

  @override
  String get adminNoActions => 'មិនទាន់មានសកម្មភាព';

  @override
  String get thisPlace => 'កន្លែងនេះ';

  @override
  String get perPerson => '/ នាក់';

  @override
  String get askTheHost => 'សួរម្ចាស់ផ្ទះ';

  @override
  String errorWith(Object error) {
    return 'កំហុស៖ $error';
  }

  @override
  String get noLocationYet => 'កន្លែងនេះមិនទាន់មានទីតាំងនៅឡើយទេ។';

  @override
  String get couldNotOpenMaps => 'មិនអាចបើក Google Maps បានទេ។';

  @override
  String get requestToBook => 'ស្នើសុំកក់';

  @override
  String get bookmark => 'រក្សាទុក';

  @override
  String get removeBookmark => 'ដករក្សាទុកចេញ';

  @override
  String get bookedThroughAngkorGo => 'បានកក់តាម AngkorGo';

  @override
  String get tripCancelQuestion => 'បោះបង់សំណើនេះ?';

  @override
  String get tripCancelRequest => 'បោះបង់សំណើ';

  @override
  String get tripRequestCancelled => 'បានបោះបង់សំណើ។';

  @override
  String get tripNoHostPhone => 'ម្ចាស់ផ្ទះមិនទាន់បានបន្ថែមលេខទូរស័ព្ទនៅឡើយទេ។';

  @override
  String get tripCouldNotOpenPhone => 'មិនអាចបើកកម្មវិធីទូរស័ព្ទបានទេ។';

  @override
  String get tripFinishQuestion => 'បញ្ចប់ដំណើរនេះ?';

  @override
  String get tripFinishThenReview => 'បន្ទាប់មកអ្នកអាចសរសេរការវាយតម្លៃបាន។';

  @override
  String get tripNotYet => 'មិនទាន់';

  @override
  String get tripFinish => 'បញ្ចប់ដំណើរ';

  @override
  String get tripMyTrips => 'ដំណើររបស់ខ្ញុំ';

  @override
  String get tripUpcoming => 'ខាងមុខ';

  @override
  String get tripPast => 'កន្លងហើយ';

  @override
  String get tripNoPast => 'មិនទាន់មានដំណើរកន្លងមក។';

  @override
  String get tripNoUpcoming =>
      'គ្មានដំណើរខាងមុខ។\nបើកកន្លែងមួយ ហើយចុច \"ស្នើសុំកក់\"។';

  @override
  String tripToday(Object time) {
    return 'ថ្ងៃនេះ $time';
  }

  @override
  String get tripWaitingHost => 'កំពុងរង់ចាំម្ចាស់ផ្ទះ';

  @override
  String get tripConfirmed => 'បានបញ្ជាក់';

  @override
  String get tripPlaceFallback => 'កន្លែង';

  @override
  String tripHostSaid(Object reason) {
    return 'ម្ចាស់ផ្ទះ៖ $reason';
  }

  @override
  String get tripDirections => 'ផ្លូវទៅ';

  @override
  String get tripCallHost => 'ហៅម្ចាស់ផ្ទះ';

  @override
  String get tripWriteReview => 'សរសេរការវាយតម្លៃ';

  @override
  String get tripRequestSent => 'បានផ្ញើសំណើ';

  @override
  String get tripHostReviewing => 'ម្ចាស់ផ្ទះកំពុងពិនិត្យ';

  @override
  String get tripUsuallyReplies => 'ជាធម្មតាឆ្លើយតបក្នុងរយៈពេលមួយថ្ងៃ';

  @override
  String get tripHostWillContact => 'ម្ចាស់ផ្ទះនឹងទាក់ទងអ្នក';

  @override
  String placeCouldNotUpdate(Object error) {
    return 'មិនអាចធ្វើបច្ចុប្បន្នភាពបានទេ៖ $error';
  }

  @override
  String get placeNoDescription => 'មិនទាន់មានការពិពណ៌នានៅឡើយទេ។';

  @override
  String get placePrice => 'តម្លៃ';

  @override
  String get placeToday => 'ថ្ងៃនេះ';

  @override
  String get placeDuration => 'រយៈពេល';

  @override
  String get placeAbout => 'អំពី';

  @override
  String get placeHostedBy => 'ម្ចាស់ផ្ទះ';

  @override
  String get placeReviews => 'ការវាយតម្លៃ';

  @override
  String get placeLocation => 'ទីតាំង';

  @override
  String get placeReviewsSoon => 'ការវាយតម្លៃទាំងអស់នឹងមកដល់ឆាប់ៗ។';

  @override
  String placeSeeAllReviews(int count) {
    return 'មើលការវាយតម្លៃទាំង $count';
  }

  @override
  String placeReviewCountParen(int count) {
    return '(ការវាយតម្លៃ $count)';
  }

  @override
  String get placeReadReviews => 'អានការវាយតម្លៃ';

  @override
  String get placeShowLess => ' បង្ហាញតិច';

  @override
  String get placeReadMore => 'អានបន្ថែម';

  @override
  String get placeVerified => 'បានផ្ទៀងផ្ទាត់';

  @override
  String placeReplyFrom(Object name) {
    return 'ការឆ្លើយតបពី $name';
  }

  @override
  String get placeFrom => 'ចាប់ពី';

  @override
  String get placeNotBookable => 'មិនទាន់អាចកក់បាន';

  @override
  String get bookNeedContact =>
      'សូមបញ្ចូលឈ្មោះ និងលេខទូរស័ព្ទ ដើម្បីឱ្យម្ចាស់ផ្ទះអាចទាក់ទងអ្នកបាន។';

  @override
  String get bookRequestSent =>
      'បានផ្ញើសំណើ! ម្ចាស់ផ្ទះនឹងឆ្លើយតប ជាធម្មតាក្នុងរយៈពេលមួយថ្ងៃ។';

  @override
  String bookCouldNotSend(Object error) {
    return 'មិនអាចផ្ញើសំណើបានទេ៖ $error';
  }

  @override
  String get bookSendRequest => 'ផ្ញើសំណើ';

  @override
  String get bookPriceAskHost => 'តម្លៃ៖ សួរម្ចាស់ផ្ទះ';

  @override
  String get bookPickDate => 'ជ្រើសរើសកាលបរិច្ឆេទ';

  @override
  String get bookGuests => 'ភ្ញៀវ';

  @override
  String get bookPeople => 'ចំនួនមនុស្ស';

  @override
  String get bookFewer => 'តិចជាងនេះ';

  @override
  String get bookMore => 'ច្រើនជាងនេះ';

  @override
  String get bookYourContact => 'ព័ត៌មានទំនាក់ទំនងរបស់អ្នក';

  @override
  String get bookYourName => 'ឈ្មោះរបស់អ្នក';

  @override
  String get bookNoteForHost => 'កំណត់ចំណាំសម្រាប់ម្ចាស់ផ្ទះ';

  @override
  String get bookNoPriceNote =>
      'បញ្ជីនេះមិនទាន់មានតម្លៃនៅឡើយទេ។ សូមព្រមព្រៀងតម្លៃជាមួយម្ចាស់ផ្ទះតាមទូរស័ព្ទ ឬអ៊ីមែល។';

  @override
  String bookPriceTimesPeople(Object price, Object people) {
    return '$price x $people';
  }

  @override
  String get bookServiceFee => 'ថ្លៃសេវា';

  @override
  String get bookTotal => 'សរុប';

  @override
  String get bookNothingCharged =>
      'មិនទាន់គិតប្រាក់ទេឥឡូវនេះ។ ម្ចាស់ផ្ទះត្រូវទទួលជាមុនសិន ជាធម្មតាក្នុងរយៈពេលមួយថ្ងៃ។ អ្នកបង់ប្រាក់ឱ្យម្ចាស់ផ្ទះដោយផ្ទាល់។';

  @override
  String get reviewTagFriendlyHost => 'ម្ចាស់ផ្ទះរួសរាយ';

  @override
  String get reviewTagGoodValue => 'តម្លៃសមរម្យ';

  @override
  String get reviewTagViews => 'ទេសភាពស្អាត';

  @override
  String get reviewTagEasyToFind => 'ងាយស្រួលរក';

  @override
  String get reviewTagFood => 'អាហារឆ្ងាញ់';

  @override
  String get reviewTagFamily => 'សមរម្យសម្រាប់គ្រួសារ';

  @override
  String get reviewRatingPoor => 'ខ្សោយ';

  @override
  String get reviewRatingOkay => 'មធ្យម';

  @override
  String get reviewRatingGood => 'ល្អ';

  @override
  String get reviewRatingGreat => 'ល្អណាស់';

  @override
  String get reviewRatingAmazing => 'អស្ចារ្យ';

  @override
  String get reviewTapStars => 'សូមចុចលើផ្កាយដើម្បីដាក់ពិន្ទុជាមុនសិន។';

  @override
  String get reviewPosted => 'អរគុណ! ការវាយតម្លៃរបស់អ្នកត្រូវបានបង្ហោះ។';

  @override
  String get reviewUpdated => 'បានធ្វើបច្ចុប្បន្នភាពការវាយតម្លៃ។';

  @override
  String reviewCouldNotPost(Object error) {
    return 'មិនអាចបង្ហោះការវាយតម្លៃបានទេ៖ $error';
  }

  @override
  String get reviewPost => 'បង្ហោះការវាយតម្លៃ';

  @override
  String get reviewUpdate => 'ធ្វើបច្ចុប្បន្នភាពការវាយតម្លៃ';

  @override
  String get reviewHowWasIt => 'តើវាយ៉ាងម៉េចដែរ?';

  @override
  String get reviewWhatStoodOut => 'តើអ្វីដែលលេចធ្លោ?';

  @override
  String get reviewTellOthers => 'ប្រាប់អ្នកផ្សេងអំពីវា';

  @override
  String get reviewHint => 'តើអ្នកដំណើរផ្សេងទៀតគួរដឹងអ្វីខ្លះ?';

  @override
  String get reviewWrite => 'សរសេរការវាយតម្លៃ';

  @override
  String get reviewEdit => 'កែការវាយតម្លៃរបស់អ្នក';

  @override
  String reviewStars(int count) {
    return '$count ផ្កាយ';
  }

  @override
  String get reviewBadgeBefore => '✓ ការវាយតម្លៃរបស់អ្នកនឹងបង្ហាញស្លាក “';

  @override
  String get reviewBadgeAfter => '”។ ម្ចាស់ផ្ទះអាចឆ្លើយតបជាសាធារណៈ។';

  @override
  String get aiIdeaQuiet => 'កន្លែងស្ងប់ស្ងាត់ មានទេសភាពស្អាត';

  @override
  String get aiIdeaStreetFood => 'អាហារតាមផ្លូវថោកៗពេលយប់';

  @override
  String get aiIdeaDayTrip => 'ដំណើរមួយថ្ងៃជិតភ្នំពេញ';

  @override
  String get aiIdeaBeach => 'ឆ្នេរ និងកោះ';

  @override
  String get aiIdeaTemples => 'ប្រាសាទពេលថ្ងៃរះ';

  @override
  String get aiError =>
      'សូមទោស ខ្ញុំមិនអាចភ្ជាប់ទៅ AI បានទេឥឡូវនេះ។ សូមពិនិត្យអ៊ីនធឺណិត ហើយព្យាយាមម្ដងទៀត។';

  @override
  String get aiAskAngkorGo => 'សួរ AngkorGo';

  @override
  String get aiMoodPrompt => 'ប្រាប់ខ្ញុំថាអ្នកចង់បានអ្វី';

  @override
  String get aiSend => 'ផ្ញើ';

  @override
  String get aiLooking => 'កំពុងស្វែងរកកន្លែងសម្រាប់អ្នក…';

  @override
  String get aiNoMatch =>
      'មិនទាន់មានកន្លែងត្រូវគ្នាទេ — សូមព្យាយាមពិពណ៌នាតាមរបៀបផ្សេង។';

  @override
  String get catHeadingSee => 'កន្លែងទេសចរណ៍ល្បីៗ';

  @override
  String get catHeadingEat => 'ម្ហូបអាហារកម្ពុជា';

  @override
  String get catHeadingDo => 'សកម្មភាពមិនគួររំលង';

  @override
  String get catNoPlaces => 'មិនទាន់មានកន្លែងនៅទីនេះទេ។';

  @override
  String catNoMatch(Object query) {
    return 'រកមិនឃើញ \"$query\"។';
  }

  @override
  String get catSearchHint => 'ស្វែងរក...';

  @override
  String get catAll => 'ទាំងអស់';

  @override
  String searchResultsFor(Object query) {
    return 'លទ្ធផលសម្រាប់ \"$query\"';
  }

  @override
  String searchNoPlaces(Object query) {
    return 'គ្មានកន្លែងត្រូវនឹង \"$query\"។';
  }

  @override
  String get explore => 'ស្វែងយល់';

  @override
  String get authWebNote =>
      'អ្នកគ្រប់គ្រងពិនិត្យពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះនីមួយៗ ជាធម្មតាក្នុងរយៈពេលពីរបីថ្ងៃ។ អ្នកអាចចូលនៅទីនេះបាន នៅពេលត្រូវបានអនុម័ត។ អ្នកដំណើរ៖ សូមប្រើកម្មវិធីទូរស័ព្ទ AngkorGo។';

  @override
  String get authHostNote =>
      'អ្នកគ្រប់គ្រងពិនិត្យពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះនីមួយៗ ជាធម្មតាក្នុងរយៈពេលពីរបីថ្ងៃ។ រហូតដល់ពេលនោះ អ្នកអាចប្រើ AngkorGo ជាអ្នកដំណើរ។';

  @override
  String get authTravelerNote =>
      'ចង់ដាក់កន្លែងរបស់អ្នក? សូមជ្រើស ម្ចាស់ផ្ទះ ខាងលើ។';

  @override
  String get authEnterEmailPassword =>
      'សូមបញ្ចូលអ៊ីមែល និងពាក្យសម្ងាត់របស់អ្នក។';

  @override
  String get authEnterBusiness =>
      'សូមបញ្ចូលឈ្មោះអាជីវកម្ម និងលេខទូរស័ព្ទរបស់អ្នក។';

  @override
  String get authCheckEmailHost =>
      'សូមពិនិត្យអ៊ីមែលរបស់អ្នក ដើម្បីបញ្ជាក់គណនី។ ពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះរបស់អ្នកត្រូវបានផ្ញើទៅអ្នកគ្រប់គ្រង។';

  @override
  String get authCheckEmail => 'សូមពិនិត្យអ៊ីមែលរបស់អ្នក ដើម្បីបញ្ជាក់គណនី។';

  @override
  String get authHostApplicationSent =>
      'បានផ្ញើពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះ។ អ្នកគ្រប់គ្រងនឹងពិនិត្យវាឆាប់ៗ។';

  @override
  String get authSomethingWrong => 'មានបញ្ហាអ្វីមួយ។ សូមព្យាយាមម្ដងទៀត។';

  @override
  String get authTypeEmailFirst =>
      'សូមវាយអ៊ីមែលរបស់អ្នកជាមុនសិន រួចចុច \"ភ្លេចពាក្យសម្ងាត់?\"';

  @override
  String authResetSent(Object email) {
    return 'បានផ្ញើអ៊ីមែលកំណត់ពាក្យសម្ងាត់ឡើងវិញទៅ $email';
  }

  @override
  String get authTagline => 'ស្វែងយល់កម្ពុជាតាមរបៀបរបស់អ្នក';

  @override
  String get authLogIn => 'ចូល';

  @override
  String get authSignUp => 'ចុះឈ្មោះ';

  @override
  String get authSignUpAs => 'ខ្ញុំចង់ចុះឈ្មោះជា';

  @override
  String get authYourName => 'ឈ្មោះរបស់អ្នក';

  @override
  String get authEmail => 'អ៊ីមែល';

  @override
  String get authPassword => 'ពាក្យសម្ងាត់';

  @override
  String get authShowPassword => 'បង្ហាញពាក្យសម្ងាត់';

  @override
  String get authHidePassword => 'លាក់ពាក្យសម្ងាត់';

  @override
  String get authForgotPassword => 'ភ្លេចពាក្យសម្ងាត់?';

  @override
  String get authCreateHostAccount => 'បង្កើតគណនីម្ចាស់ផ្ទះ';

  @override
  String get authCreateAccount => 'បង្កើតគណនី';

  @override
  String get authBrandTitle => 'ចែករំលែកកម្ពុជា\nជាមួយអ្នកដំណើរ។';

  @override
  String get authBrandSubtitle =>
      'គណនីតែមួយសម្រាប់ស្វែងយល់ ធ្វើជាម្ចាស់ផ្ទះ និងគ្រប់គ្រង AngkorGo។';

  @override
  String get authBrandPoint1 =>
      'ដាក់ដំណើរកម្សាន្ត កន្លែងអាហារ និងសកម្មភាពរបស់អ្នក';

  @override
  String get authBrandPoint2 => 'ទទួលសំណើកក់នៅកន្លែងតែមួយ';

  @override
  String get authBrandPoint3 => 'ឆ្លើយតបការវាយតម្លៃ និងបង្កើនពិន្ទុរបស់អ្នក';

  @override
  String get authTravelerWebOnly =>
      'គណនីអ្នកដំណើរអាចចូលបានតែតាមរយៈកម្មវិធីទូរស័ព្ទប៉ុណ្ណោះ។';

  @override
  String get authHostPending =>
      'ពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះរបស់អ្នកកំពុងរង់ចាំការអនុម័ត។ អ្នកអាចចូលនៅទីនេះបាន នៅពេលត្រូវបានអនុម័ត។';

  @override
  String get authHostRejected =>
      'ពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះរបស់អ្នកមិនត្រូវបានអនុម័តទេ។';

  @override
  String authHostRejectedReason(Object reason) {
    return 'ពាក្យស្នើសុំធ្វើម្ចាស់ផ្ទះរបស់អ្នកមិនត្រូវបានអនុម័តទេ៖ $reason';
  }
}
