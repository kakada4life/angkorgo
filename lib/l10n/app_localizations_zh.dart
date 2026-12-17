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

  @override
  String dashServerError(Object status) {
    return '服务器错误（$status）。请重试。';
  }

  @override
  String get tryAgain => '重试';

  @override
  String get refresh => '刷新';

  @override
  String get seeAll => '查看全部';

  @override
  String get edit => '编辑';

  @override
  String get delete => '删除';

  @override
  String get dashCouldNotLoadPage => '无法加载此页面';

  @override
  String get reasonRequired => '原因（必填）';

  @override
  String get noteOptional => '备注（选填）';

  @override
  String get statusLive => '已上线';

  @override
  String get statusAccepted => '已接受';

  @override
  String get statusPending => '待处理';

  @override
  String get statusRejected => '未通过';

  @override
  String get statusDeclined => '已拒绝';

  @override
  String get statusSuspended => '已暂停';

  @override
  String get statusCancelled => '已取消';

  @override
  String get statusCompleted => '已完成';

  @override
  String get statusEarned => '已赚取';

  @override
  String get statusComingUp => '即将到来';

  @override
  String peopleCount(int count) {
    return '$count 人';
  }

  @override
  String bookingCount(int count) {
    return '$count 个预订';
  }

  @override
  String photoCount(int count) {
    return '$count 张照片';
  }

  @override
  String reviewCount(int count) {
    return '$count 条评价';
  }

  @override
  String get moodCity => '城市';

  @override
  String get moodMountain => '山区';

  @override
  String get moodSea => '海边';

  @override
  String get moodCountryside => '乡村';

  @override
  String get reasonFake => '虚假或不实';

  @override
  String get reasonOffensive => '冒犯性内容';

  @override
  String get reasonSpam => '垃圾信息';

  @override
  String get reasonScam => '诈骗';

  @override
  String get reasonUnsafe => '不安全';

  @override
  String get reasonWrongInfo => '信息错误';

  @override
  String get reasonBadTreatment => '房东态度恶劣';

  @override
  String get reasonOther => '其他';

  @override
  String get hostDashboard => '房东后台';

  @override
  String get hostMyListings => '我的房源';

  @override
  String get hostNewListing => '新建房源';

  @override
  String get hostEditListing => '编辑房源';

  @override
  String get hostBookingRequests => '预订请求';

  @override
  String get hostReviews => '评价';

  @override
  String get hostEarnings => '收入';

  @override
  String get hostGoodMorning => '早上好';

  @override
  String get hostGoodAfternoon => '下午好';

  @override
  String get hostGoodEvening => '晚上好';

  @override
  String get hostHomeSubtitle => '这是您的房源今天的情况。';

  @override
  String get hostCouldNotLoadDashboard => '无法加载您的后台';

  @override
  String get hostLiveListings => '已上线房源';

  @override
  String hostWaitingApproval(int count) {
    return '$count 个等待审核';
  }

  @override
  String get hostNewBookingRequests => '新预订请求';

  @override
  String get hostAverageRating => '平均评分';

  @override
  String get hostEstimatedEarnings => '预计收入';

  @override
  String get hostFromFinishedTrips => '来自已完成的行程';

  @override
  String get hostNoNewRequests => '没有新请求';

  @override
  String get hostAllCaughtUp => '您已处理完毕。';

  @override
  String get hostLatestReviews => '最新评价';

  @override
  String get hostNoReviewsYet => '暂无评价';

  @override
  String get hostReviewsWillShow => '旅行者的评价会显示在这里。';

  @override
  String get hostNeedsAttention => '需要您处理';

  @override
  String hostListingNotApproved(Object name) {
    return '“$name”未通过审核';
  }

  @override
  String hostListingNotApprovedReason(Object name, Object reason) {
    return '“$name”未通过审核：$reason';
  }

  @override
  String get hostFixAndResend => '修改并重新提交';

  @override
  String get hostBookingsSubtitle => '接受或拒绝。接受后请电话联系旅行者——付款由双方直接进行。';

  @override
  String get hostFilterNew => '新的';

  @override
  String get hostFilterUpcoming => '即将到来';

  @override
  String get hostFilterPast => '过去和已关闭';

  @override
  String get hostCouldNotLoadBookings => '无法加载预订';

  @override
  String get hostNoUpcomingBookings => '没有即将到来的预订';

  @override
  String get hostNothingHereYet => '这里还没有内容';

  @override
  String get hostBookingAccepted => '已接受预订。请联系旅行者。';

  @override
  String get hostDeclineQuestion => '拒绝此请求？';

  @override
  String get hostDeclineReasonLabel => '原因（旅行者可见）';

  @override
  String get hostDeclineReasonHint => '例如：当天已订满';

  @override
  String get hostDecline => '拒绝';

  @override
  String get hostAccept => '接受';

  @override
  String get hostRequestDeclined => '已拒绝请求。';

  @override
  String get hostListingFallback => '房源';

  @override
  String hostYourReason(Object reason) {
    return '您的原因：$reason';
  }

  @override
  String hostDeleteListingQuestion(Object name) {
    return '删除“$name”？';
  }

  @override
  String get hostDeleteListingWarning => '这将删除该房源及其照片、预订和评价，且无法撤销。';

  @override
  String get hostKeepIt => '保留';

  @override
  String get hostListingDeleted => '房源已删除。';

  @override
  String get hostListingsSubtitle => '新建和编辑过的房源需经管理员审核后旅行者才能看到。';

  @override
  String get hostCouldNotLoadListings => '无法加载您的房源';

  @override
  String get hostNoListingsYet => '暂无房源';

  @override
  String get hostNoListingsYetMessage => '添加您的第一个旅游、餐厅或活动。管理员批准后即可上线。';

  @override
  String get hostCreateListing => '创建房源';

  @override
  String get hostNoListingsMatch => '没有匹配的房源';

  @override
  String hostFilterAll(int count) {
    return '全部（$count）';
  }

  @override
  String hostFilterLive(int count) {
    return '已上线（$count）';
  }

  @override
  String hostFilterPending(int count) {
    return '待审核（$count）';
  }

  @override
  String hostFilterRejected(int count) {
    return '未通过（$count）';
  }

  @override
  String hostFilterSuspended(int count) {
    return '已暂停（$count）';
  }

  @override
  String get hostSearchListings => '搜索我的房源';

  @override
  String get hostNoPrice => '无价格';

  @override
  String hostPerPerson(Object price) {
    return '$price / 人';
  }

  @override
  String get hostBookable => '可预订';

  @override
  String get hostNotBookable => '不可预订';

  @override
  String hostAdminNote(Object reason) {
    return '管理员：$reason';
  }

  @override
  String get hostEarningsSubtitle => '根据您已完成的行程估算。';

  @override
  String get hostCouldNotLoadEarnings => '无法加载收入';

  @override
  String get hostEarnedSoFar => '目前已赚取';

  @override
  String hostFinishedTrips(int count) {
    return '$count 个已完成行程';
  }

  @override
  String get hostComingUp => '即将到来';

  @override
  String hostAcceptedNotFinished(int count) {
    return '$count 个已接受，尚未完成';
  }

  @override
  String get hostThisMonth => '本月';

  @override
  String get hostGuestsHosted => '已接待客人';

  @override
  String get hostLast6Months => '最近 6 个月';

  @override
  String get hostByListing => '按房源';

  @override
  String get hostNoFinishedTrips => '暂无已完成的行程';

  @override
  String get hostNoFinishedTripsMessage => '行程完成后收入会显示在这里。';

  @override
  String get hostMoneyPerBooking => '每个预订的金额';

  @override
  String get hostNoAcceptedBookings => '暂无已接受的预订';

  @override
  String get hostNoAcceptedBookingsMessage => '接受预订请求后会显示在这里。';

  @override
  String get hostNoPriceSet => '未设置价格';

  @override
  String hostNoPriceWarning(int count) {
    return '有 $count 个预订按 \$0 计算，因为该房源没有价格。请打开 房源 → 编辑，填写“每人价格”（房源会重新交由管理员审核）。';
  }

  @override
  String get hostPaymentInfo =>
      '旅行者直接向您付款——AngkorGo 目前不经手资金，因此没有结算，我们也绝不会索要银行信息。应用内结算计划在第 2 版推出。';

  @override
  String get hostReviewsSubtitle => '感谢旅行者并回答问题——回复是公开的。';

  @override
  String get hostCouldNotLoadReviews => '无法加载评价';

  @override
  String get hostNoReviewsYetMessage => '旅行者评价您的房源后会显示在这里。';

  @override
  String hostNeedsReply(int count) {
    return '待回复（$count）';
  }

  @override
  String get hostNoReviewsMatch => '没有符合筛选条件的评价';

  @override
  String hostVerifiedCount(int count) {
    return '$count 条已验证';
  }

  @override
  String get hostReplyRemoved => '回复已删除。';

  @override
  String get hostReplyPosted => '回复已发布。';

  @override
  String get hostReportReview => '举报此评价';

  @override
  String get hostReportReviewInfo =>
      '管理员会进行审核。如果举报成立，该评价将被删除。房东同时最多可有 3 个未处理的举报。';

  @override
  String get reason => '原因';

  @override
  String get hostExplainWrong => '说明问题所在';

  @override
  String get hostAtLeast20 => '至少 20 个字符。';

  @override
  String get hostSendReport => '提交举报';

  @override
  String get hostReportSent => '举报已发送给管理员。';

  @override
  String get hostVerifiedVisit => '✓ 已验证到访';

  @override
  String get hostYourReply => '您的回复';

  @override
  String get hostYourPublicReply => '您的公开回复';

  @override
  String get hostReplyHint => '感谢您的光临……';

  @override
  String get hostPostReply => '发布回复';

  @override
  String get hostRemoveReply => '删除回复';

  @override
  String get hostReply => '回复';

  @override
  String get hostEditReply => '编辑回复';

  @override
  String get hostReport => '举报';

  @override
  String hostBadFileType(Object file) {
    return '$file：请使用 JPG、PNG 或 WEBP。';
  }

  @override
  String hostFileTooBig(Object file) {
    return '$file 超过 5 MB。';
  }

  @override
  String get hostNeedName => '请为您的房源命名。';

  @override
  String get hostPriceNumber => '价格必须是数字，例如 18 或 12.50';

  @override
  String get hostPriceRequired => '请设置每人价格。旅行者可预订此房源时必须填写。';

  @override
  String get hostMaxPeopleRange => '最多人数必须在 1 到 100 之间。';

  @override
  String get hostLatLngError => '请同时填写纬度和经度数字（或都留空）。';

  @override
  String get hostSavedNeedsReview => '已保存。主要信息的修改需先经管理员审核。';

  @override
  String get hostSentForApproval => '房源已提交审核！';

  @override
  String hostStatusLine(Object status) {
    return '状态：$status';
  }

  @override
  String get hostNewListingSubtitle => '告诉旅行者您的地方有什么特别之处。';

  @override
  String get hostSaveChanges => '保存修改';

  @override
  String get hostSendForApproval => '提交审核';

  @override
  String get hostLiveEditNote =>
      '此房源已上线。修改名称、描述、照片、类别、氛围或价格后，房源会被隐藏，直到管理员再次批准。营业时间、联系方式、预订和位置会立即更新。';

  @override
  String get hostBasics => '基本信息';

  @override
  String get hostListingName => '房源名称';

  @override
  String get hostListingNameHint => '例如：洞里萨湖日落游船';

  @override
  String get hostCategory => '类别';

  @override
  String get hostCatSee => '看——景点和地标';

  @override
  String get hostCatEat => '吃——美食和饮品';

  @override
  String get hostCatDo => '玩——旅游和活动';

  @override
  String get hostMood => '氛围';

  @override
  String get hostNoMood => '无氛围';

  @override
  String get hostDescription => '描述';

  @override
  String get hostDescriptionHint => '旅行者会看到、吃到或做什么？需要带什么？';

  @override
  String get hostPriceAndBooking => '价格和预订';

  @override
  String get hostPriceLabel => '每人价格（美元）';

  @override
  String get hostPriceRequiredHelper => '旅行者可预订时必填。';

  @override
  String get hostLeaveEmptyIfFree => '免费请留空。';

  @override
  String get hostOpeningHours => '营业时间';

  @override
  String get hostOpeningHoursHint => '例如：每天下午 3–7 点';

  @override
  String get hostCanBook => '旅行者可以发送预订请求';

  @override
  String get hostCanBookSubtitle => '您可以接受或拒绝每个请求。应用内不付款。';

  @override
  String get hostMaxPeople => '每次预订最多人数';

  @override
  String get hostContactLocation => '联系方式和位置';

  @override
  String get hostContactPhone => '联系电话';

  @override
  String get hostLatitude => '纬度';

  @override
  String get hostLongitude => '经度';

  @override
  String get hostMapsTip => '提示：在 Google 地图中右键点击您的位置，再点击数字即可复制。';

  @override
  String get hostPhotos => '照片';

  @override
  String get hostAdd => '添加';

  @override
  String get hostClickToAddPhotos => '点击添加照片';

  @override
  String get hostPhotoRules => 'JPG、PNG 或 WEBP · 每张最大 5 MB';

  @override
  String get hostNewPhoto => '新';

  @override
  String get hostPreview => '预览';

  @override
  String get hostWhatNext => '接下来：管理员通常会在一天内审核您的房源。批准后，您会在“我的房源”中看到它显示为“已上线”。';

  @override
  String get hostPreviewName => '您的房源名称';

  @override
  String get hostPreviewDesc => '您的描述会显示在这里。';

  @override
  String hostFromPrice(Object price) {
    return '$price 起 / 人';
  }

  @override
  String get adminConsole => '管理后台';

  @override
  String get adminOverview => '概览';

  @override
  String get adminHosts => '房东';

  @override
  String get adminAllListings => '所有房源';

  @override
  String get adminReports => '举报';

  @override
  String get adminUsers => '用户';

  @override
  String get adminActionLog => '操作日志';

  @override
  String get adminOverviewSubtitle => '让 AngkorGo 保持安全和最新。';

  @override
  String get adminHostApplications => '房东申请';

  @override
  String get adminWaitingDecision => '等待决定';

  @override
  String get adminListingsToReview => '待审核房源';

  @override
  String get adminNewOrEdited => '新建或已编辑';

  @override
  String get adminOpenReports => '未处理举报';

  @override
  String get adminReviewsAndPlaces => '评价和地点';

  @override
  String adminUserCounts(int travelers, int hosts) {
    return '$travelers 位旅行者 · $hosts 位房东';
  }

  @override
  String adminSuspendedCount(int count) {
    return '$count 个已暂停';
  }

  @override
  String get adminToDo => '待办';

  @override
  String get adminAllClear => '全部完成！';

  @override
  String get adminNothingWaiting => '没有等待决定的事项。';

  @override
  String adminTodoHostApplication(Object name) {
    return '房东申请：$name';
  }

  @override
  String adminApplied(Object date) {
    return '申请于 $date';
  }

  @override
  String adminTodoListing(Object name) {
    return '房源：$name';
  }

  @override
  String adminByHost(Object name) {
    return '来自 $name';
  }

  @override
  String get adminUnknownHost => '未知房东';

  @override
  String adminTodoReport(Object type, Object reason) {
    return '对$type的举报：$reason';
  }

  @override
  String adminFromUser(Object name) {
    return '来自 $name';
  }

  @override
  String get adminAUser => '某用户';

  @override
  String get adminTargetReview => '评价';

  @override
  String get adminTargetPlace => '房源';

  @override
  String get adminTargetHostApplication => '房东申请';

  @override
  String get adminTargetUser => '用户';

  @override
  String get adminRecentDecisions => '最近的决定';

  @override
  String get adminFullLog => '完整日志';

  @override
  String get adminNoDecisions => '暂无决定';

  @override
  String get adminDefaultName => '管理员';

  @override
  String get adminDefaultUser => '用户';

  @override
  String get actionApproveHost => '批准房东';

  @override
  String get actionRejectHost => '拒绝房东';

  @override
  String get actionSuspendUser => '暂停用户';

  @override
  String get actionUnsuspendUser => '恢复用户';

  @override
  String get actionUpholdReport => '举报成立';

  @override
  String get actionRejectReport => '驳回举报';

  @override
  String get actionPlaceApproved => '批准房源';

  @override
  String get actionPlaceRejected => '拒绝房源';

  @override
  String get actionPlaceSuspended => '暂停房源';

  @override
  String get actionPlacePending => '房源重新审核';

  @override
  String get adminHostsSubtitle => '旅行者申请成为房东。批准后即可创建房源。';

  @override
  String get adminTabWaiting => '等待中';

  @override
  String get adminTabApproved => '已批准';

  @override
  String get adminTabRejected => '已拒绝';

  @override
  String get adminTabAllHosts => '所有房东';

  @override
  String get adminNoApplications => '没有待处理的申请';

  @override
  String get adminNoHosts => '暂无房东';

  @override
  String adminRejectQuestion(Object name) {
    return '拒绝 $name？';
  }

  @override
  String get adminRejectApplicationMessage => '申请人会看到此原因，并可再次申请。';

  @override
  String get adminRejectApplicationHint => '例如：请填写真实的电话号码';

  @override
  String get adminReject => '拒绝';

  @override
  String get adminApprove => '批准';

  @override
  String get adminApproveNow => '立即批准';

  @override
  String get adminSuspend => '暂停';

  @override
  String get adminRestore => '恢复';

  @override
  String adminNowHost(Object name) {
    return '$name 现在是房东了。';
  }

  @override
  String get adminApplicationRejected => '申请已拒绝。';

  @override
  String adminSuspendQuestion(Object name) {
    return '暂停 $name？';
  }

  @override
  String get adminThisHost => '此房东';

  @override
  String get adminThisUser => '此用户';

  @override
  String get adminSuspendHostMessage => '其房源将对旅行者隐藏，且无法再预订、评价或举报。';

  @override
  String get adminHostRestored => '房东已恢复。';

  @override
  String get adminHostSuspended => '房东已暂停。';

  @override
  String adminJoined(Object date) {
    return '加入于 $date';
  }

  @override
  String adminApplicant(Object name) {
    return '申请人：$name';
  }

  @override
  String get adminUnknown => '未知';

  @override
  String get adminSuspendedTag => '（已暂停）';

  @override
  String adminReasonLine(Object reason) {
    return '原因：$reason';
  }

  @override
  String get adminListingsSubtitle => '在旅行者看到之前审核新建和编辑过的房源。';

  @override
  String get adminTabToReview => '待审核';

  @override
  String get adminSearchNameOrHost => '搜索名称或房东';

  @override
  String get adminNothingToReview => '没有待审核内容';

  @override
  String get adminNiceWork => '干得好！';

  @override
  String get adminNoListingsHere => '这里没有房源';

  @override
  String get adminRejectListingMessage => '房东会看到此原因并可以修改房源。';

  @override
  String get adminSuspendListingMessage => '该房源会立即对旅行者隐藏。';

  @override
  String get adminRejectListingHint => '例如：照片模糊，请上传更清晰的照片';

  @override
  String get adminSuspendListingHint => '例如：多次举报船只不安全';

  @override
  String adminListingLive(Object name) {
    return '“$name”已上线。';
  }

  @override
  String get adminListingRejected => '房源已拒绝。';

  @override
  String get adminListingSuspended => '房源已暂停。';

  @override
  String adminHostLine(Object name) {
    return '房东：$name';
  }

  @override
  String get adminNone => '无';

  @override
  String adminBookableMax(int count) {
    return '可预订（最多 $count 人）';
  }

  @override
  String get adminCheckMaps => '在 Google 地图上查看';

  @override
  String adminLastReason(Object reason) {
    return '上次原因：$reason';
  }

  @override
  String get adminNoPhotos => '没有照片';

  @override
  String get adminReportsSubtitle => '查看旅行者和房东举报的内容。做决定前请先查看举报人的记录。';

  @override
  String get adminTabOpen => '未处理';

  @override
  String get adminTabUpheld => '成立';

  @override
  String get adminNoOpenReports => '没有未处理的举报';

  @override
  String get adminCommunityGood => '社区秩序良好！';

  @override
  String get adminNothingHere => '这里没有内容';

  @override
  String get adminUpholdDeleteQuestion => '判定成立并删除该评价？';

  @override
  String get adminUpholdQuestion => '判定此举报成立？';

  @override
  String get adminRejectReportQuestion => '驳回此举报？';

  @override
  String get adminUpholdReviewMessage => '该评价将被删除，其他相关的未处理举报也会关闭。';

  @override
  String get adminUpholdPlaceMessage => '之后如有需要，请暂停该房源或其房东。';

  @override
  String get adminRejectReportMessage => '被举报的内容不会有任何变化。';

  @override
  String get adminUphold => '判定成立';

  @override
  String get adminUpholdDelete => '判定成立并删除评价';

  @override
  String get adminRejectReport => '驳回举报';

  @override
  String get adminReportUpheld => '举报已判定成立。';

  @override
  String get adminReportRejected => '举报已驳回。';

  @override
  String get adminSuspendListingQuestion => '暂停此房源？';

  @override
  String get adminHiddenRightAway => '会立即对旅行者隐藏。';

  @override
  String adminOnTarget(Object type, Object date) {
    return '针对$type · $date';
  }

  @override
  String adminReportedBy(Object name, Object role) {
    return '举报人：$name（$role）';
  }

  @override
  String get adminLoadingTrackRecord => '正在加载记录……';

  @override
  String adminTrackRecord(int sent, int upheld, int rejected) {
    return '已发送 $sent 个举报 · $upheld 个成立 · $rejected 个驳回';
  }

  @override
  String adminRightRate(int rate) {
    return '$rate% 准确';
  }

  @override
  String adminNoteLine(Object note) {
    return '管理员备注：$note';
  }

  @override
  String get adminReviewGone => '此评价已不存在（已删除）。';

  @override
  String get adminListingGone => '此房源已不存在。';

  @override
  String adminOnPlace(Object name) {
    return '针对 $name';
  }

  @override
  String get adminAListing => '某房源';

  @override
  String get adminVerifiedVisitTag => '已验证到访';

  @override
  String get adminNoText => '（无文字）';

  @override
  String get adminSuspendListing => '暂停房源';

  @override
  String get adminUsersSubtitle => '所有拥有 AngkorGo 账户的人。';

  @override
  String get adminSearchNameOrPhone => '搜索姓名或电话';

  @override
  String get adminFilterAll => '全部';

  @override
  String get adminFilterTravelers => '旅行者';

  @override
  String get adminFilterHosts => '房东';

  @override
  String get adminFilterAdmins => '管理员';

  @override
  String get adminSuspendedOnly => '仅显示已暂停';

  @override
  String get adminNoUsersMatch => '没有匹配的用户';

  @override
  String get adminSuspendUserMessage => '他们将无法再预订、评价或举报。如果是房东，其房源将被隐藏。';

  @override
  String get adminUserRestored => '用户已恢复。';

  @override
  String get adminUserSuspended => '用户已暂停。';

  @override
  String get adminNoName => '无姓名';

  @override
  String adminYou(Object name) {
    return '$name（您）';
  }

  @override
  String get adminLogSubtitle => '最近 200 条管理员决定，均不可编辑。';

  @override
  String get adminLogFilterReviewReports => '评价举报';

  @override
  String get adminLogFilterListings => '房源';

  @override
  String get adminNoActions => '暂无操作';
}
