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
}
