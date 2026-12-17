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
}
