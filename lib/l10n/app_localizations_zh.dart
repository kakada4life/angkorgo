// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get navHome => '首页';

  @override
  String get navSee => '观光';

  @override
  String get navEat => '美食';

  @override
  String get navDo => '玩乐';

  @override
  String get navMyTrip => '我的行程';

  @override
  String get homeHeadline => '今天想去哪里逛逛？';

  @override
  String get homeProfileTooltip => '个人资料与设置';

  @override
  String get homeSearchHint => '搜索寺庙、美食、活动…';

  @override
  String get homeAiTitle => '不知道从哪里开始？';

  @override
  String get homeAiSubtitle => '描述你想要的，让 AI 帮你找';

  @override
  String get homeFeaturedBadge => '本周精选';

  @override
  String get homeFeaturedTitle => '吴哥窟日出';

  @override
  String get homeFeaturedSubtitle => '避开人潮 —— 最美的光线在黎明之前。';

  @override
  String get homeFeaturedButton => '计划行程';

  @override
  String get homePopular => '本周热门';

  @override
  String get homeNearYou => '你附近';

  @override
  String get homeNoPlaces => '暂时还没有地点。';

  @override
  String homeLoadError(Object error) {
    return '无法加载地点：$error';
  }

  @override
  String get accountSuspendedTitle => '账户已被暂停';

  @override
  String get accountSuspendedBody =>
      '管理员已暂停你的账户。你仍可浏览，但无法预订、评价、举报或管理房源。如果你认为这是误操作，请联系 AngkorGo 团队。';

  @override
  String accountSuspendedReason(Object reason) {
    return '原因：$reason';
  }

  @override
  String get settings => '设置';

  @override
  String get back => '返回';

  @override
  String get account => '账户';

  @override
  String get editProfile => '编辑个人资料';

  @override
  String get editProfileSubtitle => '姓名和电话';

  @override
  String get changePassword => '修改密码';

  @override
  String get hosting => '商家';

  @override
  String get appearance => '外观';

  @override
  String get theme => '主题';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get language => '语言';

  @override
  String get about => '关于';

  @override
  String get aboutAngkorGo => '关于 AngkorGo';

  @override
  String version(Object version) {
    return '版本 $version';
  }

  @override
  String get aboutLegalese => '一款由大学团队开发的柬埔寨旅行应用。';

  @override
  String get signOut => '退出登录';

  @override
  String get signOutQuestion => '确定退出登录？';

  @override
  String get stay => '留下';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String somethingWentWrong(Object error) {
    return '出错了：$error';
  }

  @override
  String get roleTraveler => '旅行者';

  @override
  String get roleHost => '商家';

  @override
  String get roleAdmin => '管理员';

  @override
  String get fullName => '全名';

  @override
  String get phone => '电话';

  @override
  String get phoneHint => '电话，例如 +855 12 000 000';

  @override
  String get profileSaved => '个人资料已保存。';

  @override
  String get newPassword => '新密码';

  @override
  String get repeatNewPassword => '再次输入新密码';

  @override
  String get passwordTooShort => '密码至少需要 6 个字符。';

  @override
  String get passwordsDontMatch => '两次输入的密码不一致。';

  @override
  String get passwordChanged => '密码已修改。';

  @override
  String get becomeHost => '成为商家';

  @override
  String get becomeHostIntro =>
      '在 AngkorGo 上发布你的旅游团、美食店或活动。管理员会审核你的申请，通常需要几天时间。';

  @override
  String get becomeHostSubtitle => '发布你自己的旅游团、美食或活动';

  @override
  String get businessName => '商家名称';

  @override
  String get contactEmail => '联系邮箱';

  @override
  String get whatDoYouOffer => '你提供什么服务？（选填）';

  @override
  String get sendApplication => '提交申请';

  @override
  String get fillBusinessFields => '请填写商家名称、电话和邮箱。';

  @override
  String get applicationSent => '申请已提交！';

  @override
  String get youreHost => '你已是商家';

  @override
  String get youreHostSubtitle => '请在网页管理后台管理你的发布（用 Chrome 打开）';

  @override
  String get applicationPending => '商家申请已提交';

  @override
  String get applicationPendingSubtitle => '正在等待管理员审核';

  @override
  String get notApproved => '未通过';

  @override
  String get tapToApplyAgain => '点击重新申请';

  @override
  String get profile => '个人资料';

  @override
  String get hostProfileHint => '旅行者会在你的发布和评价回复中看到你的名字。';

  @override
  String get nameOrBusiness => '姓名或商家名称';

  @override
  String emailLabel(Object email) {
    return '邮箱：$email';
  }

  @override
  String get saveProfile => '保存个人资料';

  @override
  String get updatePassword => '更新密码';

  @override
  String get passwordHelper => '至少 6 个字符。';

  @override
  String get passwordUpdated => '密码已更新。';

  @override
  String get deleteAccount => '删除账户';

  @override
  String get deleteAccountHint => '永久删除你的账户和所有发布。';

  @override
  String get deleteMyAccount => '删除我的账户';

  @override
  String get deleteAccountQuestion => '确定删除你的账户？';

  @override
  String get deleteAccountWarning => '你的个人资料、所有发布、照片、预订和评价都将被永久删除，且无法恢复。';

  @override
  String get typeDeleteToConfirm => '输入 DELETE 以确认';

  @override
  String get deleteForever => '永久删除';
}
