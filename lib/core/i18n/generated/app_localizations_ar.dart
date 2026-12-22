// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'نوكي للسائقين';

  @override
  String get loginEmailLabel => 'البريد الإلكتروني';

  @override
  String get loginPhoneLabel => 'رقم الهاتف';

  @override
  String get loginPasswordLabel => 'كلمة المرور';

  @override
  String get loginSubmit => 'تسجيل الدخول';

  @override
  String get loginSubmitting => 'جارٍ تسجيل الدخول…';

  @override
  String get loginEmailRequired => 'أدخل بريدك الإلكتروني';

  @override
  String get loginEmailInvalid => 'أدخل بريدًا إلكترونيًا صالحًا';

  @override
  String get loginPhoneRequired => 'أدخل رقم هاتفك';

  @override
  String get loginPhoneInvalid => 'أدخل رقم هاتف صالحًا لهذا البلد';

  @override
  String get loginUseEmailInstead => 'استخدام البريد الإلكتروني بدلاً من ذلك';

  @override
  String get loginUsePhoneInstead => 'استخدام رقم الهاتف بدلاً من ذلك';

  @override
  String get loginPasswordRequired => 'أدخل كلمة المرور';

  @override
  String get loginShowPassword => 'إظهار كلمة المرور';

  @override
  String get loginHidePassword => 'إخفاء كلمة المرور';

  @override
  String get loginHeadline => 'تسجيل الدخول إلى نوكي للسائقين';

  @override
  String get loginSubheadline => 'استخدم الحساب الذي زوّدتك به منظمتك.';

  @override
  String get mfaEnrollHeadline => 'إعداد المصادقة الثنائية';

  @override
  String get mfaEnrollInstructions =>
      'يتطلب حسابك خطوة أمان إضافية. افتح تطبيق مصادقة (مثل Google Authenticator أو Authy) وأضف هذا الحساب باستخدام المفتاح أدناه.';

  @override
  String get mfaEnrollSecretLabel => 'مفتاح الإعداد';

  @override
  String get mfaEnrollCopySecret => 'نسخ';

  @override
  String get mfaEnrollSecretCopied => 'تم نسخ مفتاح الإعداد';

  @override
  String get mfaEnrollCodeLabel => 'رمز مكوّن من 6 أرقام';

  @override
  String get mfaEnrollCodeRequired =>
      'أدخل الرمز المكوّن من 6 أرقام من تطبيق المصادقة';

  @override
  String get mfaEnrollCodeInvalidFormat =>
      'أدخل الأرقام الستة المعروضة في تطبيقك';

  @override
  String get mfaEnrollSubmit => 'تأكيد';

  @override
  String get mfaEnrollLoadingSecret => 'جارٍ تحضير إعداد المصادقة الثنائية…';

  @override
  String get mfaRecoveryCodesHeadline => 'احفظ رموز الاسترداد الخاصة بك';

  @override
  String get mfaRecoveryCodesWarning =>
      'يمكن استخدام كل رمز مرة واحدة فقط إذا فقدت الوصول إلى تطبيق المصادقة. لن تُعرض مرة أخرى - احفظها الآن في مكان آمن.';

  @override
  String get mfaRecoveryCodesCopyAll => 'نسخ الكل';

  @override
  String get mfaRecoveryCodesCopied => 'تم نسخ رموز الاسترداد';

  @override
  String get mfaRecoveryCodesAcknowledge => 'لقد حفظت هذه الرموز';

  @override
  String get mfaVerifyHeadline => 'أدخل رمز المصادقة الخاص بك';

  @override
  String get mfaVerifyInstructions => 'افتح تطبيق المصادقة وأدخل الرمز الحالي.';

  @override
  String get mfaVerifyCodeLabel => 'رمز مكوّن من 6 أرقام';

  @override
  String get mfaVerifyCodeRequired =>
      'أدخل الرمز المكوّن من 6 أرقام من تطبيق المصادقة';

  @override
  String get mfaVerifySubmit => 'تحقق';

  @override
  String get mfaVerifyUseRecoveryCode => 'استخدام رمز استرداد بدلاً من ذلك';

  @override
  String get mfaVerifyUseAuthenticatorCode =>
      'استخدام رمز المصادقة بدلاً من ذلك';

  @override
  String get mfaVerifyRecoveryCodeLabel => 'رمز الاسترداد';

  @override
  String get mfaVerifyRecoveryCodeRequired =>
      'أدخل أحد رموز الاسترداد الخاصة بك';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navWork => 'العمل';

  @override
  String get navActivity => 'النشاط';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String homeGreeting(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get homeNoVehicle => 'لا توجد مركبة مخصصة بعد';

  @override
  String get homeVehicleLabel => 'المركبة المخصصة';

  @override
  String get homeCountryLabel => 'الدولة';

  @override
  String get homeCapabilitiesLabel => 'الخدمات';

  @override
  String get homeNoServices => 'لا توجد خدمات بعد';

  @override
  String get homeWorkFeedSummaryTitle => 'قائمة المهام';

  @override
  String homeWorkFeedSummaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهام مفتوحة',
      one: 'مهمة واحدة مفتوحة',
      zero: 'لا توجد مهام مفتوحة',
    );
    return '$_temp0';
  }

  @override
  String get vehiclesTitle => 'المركبات';

  @override
  String get vehiclesEmpty => 'لا توجد مركبات في ملفك الشخصي';

  @override
  String get vehiclesEmptyBody => 'ستظهر هنا المركبات التي تخصصها لك منظمتك.';

  @override
  String get vehicleTypeCar => 'سيارة';

  @override
  String get vehicleTypeMotorcycle => 'دراجة نارية';

  @override
  String get vehicleStatusPendingValidation => 'بانتظار التحقق';

  @override
  String get vehicleStatusActive => 'نشطة';

  @override
  String get vehicleStatusSuspended => 'موقوفة';

  @override
  String get vehicleStatusRetired => 'خارج الخدمة';

  @override
  String get vehiclePlateLabel => 'رقم اللوحة';

  @override
  String get availabilityTitle => 'التوفر';

  @override
  String get availabilityStatusOffline => 'غير متصل';

  @override
  String get availabilityStatusAvailable => 'متاح';

  @override
  String get availabilityStatusBusy => 'مشغول';

  @override
  String get availabilityUpdating => 'جارٍ التحديث…';

  @override
  String get availabilityUpdateFailed => 'تعذّر تحديث حالة توفرك';

  @override
  String availabilityActiveMissions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توصيلات نشطة',
      one: 'توصيلة نشطة واحدة',
      zero: 'لا توجد توصيلات نشطة',
    );
    return '$_temp0';
  }

  @override
  String availabilityActiveRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رحلات نشطة',
      one: 'رحلة نشطة واحدة',
      zero: 'لا توجد رحلات نشطة',
    );
    return '$_temp0';
  }

  @override
  String availabilityPendingOffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عروض رحلات معلّقة',
      one: 'عرض رحلة معلّق واحد',
      zero: 'لا توجد عروض رحلات معلّقة',
    );
    return '$_temp0';
  }

  @override
  String get workFeedTitle => 'قائمة المهام';

  @override
  String get workFeedEmpty => 'لا توجد مهام مسندة الآن';

  @override
  String get workFeedEmptyBody =>
      'ستظهر هنا مهام التوصيل والرحلات الجديدة المسندة إليك.';

  @override
  String get workFeedTypeDelivery => 'توصيل';

  @override
  String get workFeedTypeRide => 'رحلة';

  @override
  String get workFeedFilterAll => 'الكل';

  @override
  String get workFeedFilterDelivery => 'توصيل';

  @override
  String get workFeedFilterRides => 'رحلات';

  @override
  String get workFeedFilterActive => 'نشطة';

  @override
  String get workFeedFilterPending => 'معلّقة';

  @override
  String deliveryCodBadge(String amount) {
    return 'الدفع عند الاستلام: $amount';
  }

  @override
  String get financeAmountToCollectLabel => 'المبلغ المطلوب تحصيله';

  @override
  String get financeAmountToCollectHint =>
      'قم بتحصيل هذا المبلغ من العميل قبل إنهاء التوصيلة.';

  @override
  String get financeCodSafetyNotice =>
      'هذا المبلغ يعود إلى نوكي حتى تتم تسويته. لا يُعد من أرباح السائق.';

  @override
  String get financeEstimatedFareLabel => 'الأجرة التقديرية';

  @override
  String get financeEstimatedFareHint =>
      'يُعرض كسياق تشغيلي للرحلة وليس كدفعة نهائية للسائق.';

  @override
  String get missionDetailTitle => 'المهمة';

  @override
  String get missionSectionPickup => 'الاستلام';

  @override
  String get missionSectionDropoff => 'التسليم';

  @override
  String get missionSectionFinancial => 'المعلومات المالية';

  @override
  String get missionSectionMission => 'المهمة';

  @override
  String get missionSectionEvidence => 'التحقق من التسليم';

  @override
  String get missionSectionIncidents => 'الحوادث';

  @override
  String get missionSectionNotAvailable => 'غير متاح لهذه المهمة';

  @override
  String get missionCallAction => 'اتصال';

  @override
  String get missionNavigateAction => 'التوجيه';

  @override
  String get missionFinancialCodLabel => 'الدفع عند الاستلام';

  @override
  String get missionFinancialNoCurrency => 'رمز العملة غير متاح لهذا المبلغ';

  @override
  String missionLineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عناصر',
      one: 'عنصر واحد',
      zero: 'لا توجد عناصر',
    );
    return '$_temp0';
  }

  @override
  String get missionTimestampAssigned => 'تم الإسناد';

  @override
  String get missionTimestampOutForDelivery => 'قيد التوصيل';

  @override
  String get missionTimestampDelivered => 'تم التسليم';

  @override
  String get missionTimestampFailed => 'فشل التسليم';

  @override
  String get missionStatusReadyForDispatch => 'جاهزة للإرسال';

  @override
  String get missionStatusAssigned => 'مسندة';

  @override
  String get missionStatusOutForDelivery => 'قيد التوصيل';

  @override
  String get missionStatusDelivered => 'تم التسليم';

  @override
  String get missionStatusFailed => 'فشلت';

  @override
  String get missionStatusCancelled => 'ملغاة';

  @override
  String get missionOtpRequestCta => 'طلب رمز التسليم';

  @override
  String get missionOtpRequestAgainCta => 'طلب رمز جديد';

  @override
  String missionOtpChallengeStatus(String status) {
    return 'حالة الرمز: $status';
  }

  @override
  String get missionOtpCodeLabel => 'رمز مكوّن من 6 أرقام';

  @override
  String get missionOtpVerifyCta => 'تحقق من الرمز';

  @override
  String get missionOtpVerifiedLabel => 'تم التحقق من رمز التسليم';

  @override
  String get otpStatusPending => 'قيد الانتظار';

  @override
  String get otpStatusVerified => 'تم التحقق';

  @override
  String get otpStatusExpired => 'منتهي الصلاحية';

  @override
  String get otpStatusLocked => 'مقفل';

  @override
  String get otpStatusRevoked => 'ملغى';

  @override
  String get missionCompleteCta => 'إنهاء المهمة';

  @override
  String get missionCompleteRequiresOtp => 'تحقق من رمز التسليم قبل الإنهاء';

  @override
  String get missionCompleteRequiresOutForDelivery =>
      'يمكن إنهاء هذه المهمة بمجرد أن تصبح قيد التوصيل';

  @override
  String get missionAlreadyCompleted => 'تم إنهاء هذه المهمة بالفعل';

  @override
  String get incidentTypeLabel => 'نوع الحادثة';

  @override
  String get incidentTypeDelay => 'تأخير';

  @override
  String get incidentTypeVehicleIssue => 'عطل في المركبة';

  @override
  String get incidentTypeSafety => 'سلامة';

  @override
  String get incidentTypeOther => 'أخرى';

  @override
  String get incidentStatusOpen => 'مفتوحة';

  @override
  String get incidentStatusResolved => 'تم الحل';

  @override
  String get incidentCommentLabel => 'ملاحظة (اختياري)';

  @override
  String get incidentSubmitCta => 'الإبلاغ عن حادثة';

  @override
  String get incidentsEmpty => 'لا توجد حوادث مُبلّغ عنها';

  @override
  String get qrEntryTitle => 'إدخال رمز QR';

  @override
  String get qrEntryHint => 'أدخل رمز QR الخاص بالتسليم يدويًا.';

  @override
  String get qrEntryTokenLabel => 'رمز QR';

  @override
  String get qrEntrySubmitCta => 'إرسال';

  @override
  String get qrEntryUseCameraCta => 'المسح بالكاميرا';

  @override
  String get qrScanTitle => 'مسح رمز QR';

  @override
  String get qrScanHint => 'وجّه الكاميرا نحو رمز QR الخاص بالتوصيلة.';

  @override
  String get qrScanManualEntryCta => 'إدخال الرمز يدويًا';

  @override
  String get qrScanPermissionDenied =>
      'تم رفض الوصول إلى الكاميرا. أدخل الرمز يدويًا بدلاً من ذلك.';

  @override
  String get qrScanCameraUnavailable =>
      'المسح بالكاميرا غير متاح على هذا الجهاز. أدخل الرمز يدويًا بدلاً من ذلك.';

  @override
  String get serviceTypeTaxi => 'تاكسي';

  @override
  String get serviceTypeTaxiMoto => 'تاكسي دراجة';

  @override
  String get serviceTypeCourier => 'توصيل سريع';

  @override
  String get serviceTypeCargo => 'شحن';

  @override
  String get vehicleClassVan => 'شاحنة صغيرة';

  @override
  String get vehicleClassTruckSmall => 'شاحنة صغيرة الحجم';

  @override
  String get vehicleClassTruckMedium => 'شاحنة متوسطة';

  @override
  String get vehicleClassTruckLarge => 'شاحنة كبيرة';

  @override
  String get mobilityCargoSectionTitle => 'الشحنة';

  @override
  String get mobilityCargoVehicleRequiredLabel => 'المركبة المطلوبة';

  @override
  String get mobilityCargoWeightLabel => 'الوزن';

  @override
  String get mobilityCargoQuantityLabel => 'الكمية';

  @override
  String get mobilityCargoDimensionsLabel => 'الأبعاد';

  @override
  String get mobilityCargoFragileLabel => 'قابل للكسر';

  @override
  String get mobilityCargoDescriptionLabel => 'الوصف';

  @override
  String get mobilityOfferLabel => 'عرض';

  @override
  String get mobilityRideLabel => 'رحلة نشطة';

  @override
  String get mobilityOfferDetailTitle => 'عرض رحلة';

  @override
  String get mobilityOfferNoLongerAvailable => 'هذا العرض لم يعد متاحًا';

  @override
  String get mobilityEstimatedFareLabel => 'الأجرة المقدّرة';

  @override
  String get mobilityAcceptOfferCta => 'قبول العرض';

  @override
  String get mobilityOfferExpiresInLabel => 'تنتهي خلال';

  @override
  String get mobilityOfferExpiredLabel => 'انتهى العرض';

  @override
  String get mobilityDriverNetLabel => 'أرباحك';

  @override
  String get mobilityCommissionLabel => 'عمولة NOKI';

  @override
  String get mobilityDistanceToPickupLabel => 'المسافة إلى العميل';

  @override
  String get mobilityTripDistanceLabel => 'مسافة الرحلة';

  @override
  String get mobilityEtaLabel => 'المدة المقدرة';

  @override
  String get mobilityPaymentMethodLabel => 'طريقة الدفع';

  @override
  String get mobilityPaymentMethodCash => 'نقدًا';

  @override
  String get mobilityPaymentMethodMobileMoney => 'موبايل موني';

  @override
  String get mobilityRefuseOfferCta => 'رفض';

  @override
  String get mobilityOfferDeclineConfirmTitle => 'رفض هذه الرحلة؟';

  @override
  String get mobilityOfferDeclineConfirmBody =>
      'لن تتعرض لأي عقاب أبدًا لرفض رحلة غير آمنة أو غير مناسبة.';

  @override
  String get mobilityOfferDeclineConfirmCta => 'نعم، رفض';

  @override
  String get mobilityRideDetailTitle => 'الرحلة';

  @override
  String get mobilityFareLabel => 'الأجرة';

  @override
  String get mobilityTimelineTitle => 'السجل الزمني';

  @override
  String get mobilityRideNoActionsAvailable =>
      'لا توجد إجراءات متاحة لهذه الرحلة حاليًا';

  @override
  String get rideStatusDriverAssigned => 'مسندة';

  @override
  String get rideStatusDriverEnRoute => 'السائق في الطريق';

  @override
  String get rideStatusDriverArrived => 'وصل السائق';

  @override
  String get rideStatusInProgress => 'قيد التنفيذ';

  @override
  String get rideStatusCompleted => 'مكتملة';

  @override
  String get rideStatusCancelled => 'ملغاة';

  @override
  String get rideActionMarkEnRoute => 'التوجه الآن';

  @override
  String get rideActionMarkArrived => 'تسجيل الوصول';

  @override
  String get rideActionStart => 'بدء الرحلة';

  @override
  String get rideActionComplete => 'إنهاء الرحلة';

  @override
  String get rideActionCancel => 'إلغاء الرحلة';

  @override
  String get mobilityIncidentTypeRide => 'رحلة';

  @override
  String get mobilityIncidentTypeDriver => 'سائق';

  @override
  String get mobilityIncidentTypeCustomerComplaint => 'شكوى عميل';

  @override
  String get mobilityIncidentStatusInProgress => 'قيد المعالجة';

  @override
  String get mobilityIncidentStatusDismissed => 'مرفوضة';

  @override
  String get settingsTitle => 'الملف الشخصي';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsThemeSystem => 'النظام';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsLogout => 'تسجيل الخروج';

  @override
  String get settingsLogoutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get settingsLogoutConfirmBody =>
      'ستحتاج إلى تسجيل الدخول مرة أخرى للوصول إلى عملك.';

  @override
  String get settingsCancel => 'إلغاء';

  @override
  String get settingsAlertsTitle => 'تنبيهات الرحلات';

  @override
  String get settingsVibrationToggle => 'الاهتزاز عند رحلة جديدة';

  @override
  String get settingsVoiceToggle => 'الإعلان الصوتي عند رحلة جديدة';

  @override
  String get profileIdentityEyebrow => 'هوية السائق';

  @override
  String get profileNoEmail => 'لا يوجد بريد تواصل متاح';

  @override
  String get profileOperationalTitle => 'الحالة التشغيلية';

  @override
  String get profileOrganizationTitle => 'الجهة';

  @override
  String get profileOrganizationLabel => 'الجهة';

  @override
  String get profileVehicleTitle => 'المركبة والخدمات';

  @override
  String get profileActivationTitle => 'التفعيل والمستندات';

  @override
  String get profileDocumentsBackendRequired =>
      'مستندات السائق ونقاط الامتثال تحتاج إلى دعم من الواجهة الخلفية.';

  @override
  String get profileActivityTitle => 'النشاط التشغيلي';

  @override
  String get profileActivityBody =>
      'سجل التوصيلات المكتملة وسجل رحلات التنقل متاحان كلاهما اليوم.';

  @override
  String get profileNotificationsBackendRequired =>
      'مركز إشعارات مخصص يحتاج إلى دعم من الواجهة الخلفية.';

  @override
  String get profilePreferencesTitle => 'التفضيلات';

  @override
  String get profileOpenVehicles => 'فتح المركبات';

  @override
  String get profileOpenHistory => 'فتح سجل التوصيلات';

  @override
  String get profileOpenMobilityHistory => 'فتح سجل التنقل';

  @override
  String get mobilityHistoryTitle => 'سجل التنقل';

  @override
  String get mobilityHistoryEmpty => 'لا توجد رحلات تنقل مكتملة بعد';

  @override
  String get profileVehicleUnavailable => 'لا توجد مركبة مخصصة بعد';

  @override
  String get profileStatusDelivery => 'التوصيل';

  @override
  String get profileStatusMobility => 'التنقل';

  @override
  String get profileStatusAvailability => 'التوفر';

  @override
  String get profileStatusOnboarding => 'التفعيل';

  @override
  String get profileStatusActive => 'نشط';

  @override
  String get profileStatusInactive => 'غير نشط';

  @override
  String get profileStatusSuspended => 'موقوف';

  @override
  String get profileStatusOffline => 'غير متصل';

  @override
  String get profileStatusAvailable => 'متاح';

  @override
  String get profileStatusBusy => 'مشغول';

  @override
  String get profileStatusDraft => 'مسودة';

  @override
  String get profileStatusSubmitted => 'تم الإرسال';

  @override
  String get profileStatusUnderReview => 'قيد المراجعة';

  @override
  String get profileStatusApproved => 'مقبول';

  @override
  String get profileStatusRejected => 'مرفوض';

  @override
  String get accessDeniedTitle => 'لا يمكن لهذا الحساب استخدام نوكي للسائقين';

  @override
  String get accessDeniedBody =>
      'حسابك غير مسجل كسائق في أي منظمة. تواصل مع منظمتك إذا كنت تعتقد أن هذا خطأ.';

  @override
  String get accessDeniedSignOut => 'تسجيل الخروج';

  @override
  String get errorNetwork =>
      'لا يوجد اتصال. تحقق من اتصالك بالإنترنت وحاول مرة أخرى.';

  @override
  String get errorTimeout =>
      'استغرق الخادم وقتًا طويلاً للاستجابة. حاول مرة أخرى.';

  @override
  String get errorUnauthenticated => 'انتهت صلاحية جلستك. سجّل الدخول من جديد.';

  @override
  String get errorForbidden => 'ليس لديك صلاحية الوصول إلى هذا.';

  @override
  String get errorNotFound => 'لم نتمكن من العثور على ذلك.';

  @override
  String get errorValidation => 'بعض المعلومات غير صالحة.';

  @override
  String get errorConflict => 'تعذّر إتمام هذا الإجراء بسبب تعارض في البيانات.';

  @override
  String get errorRateLimited =>
      'محاولات كثيرة جدًا. انتظر لحظة ثم حاول مرة أخرى.';

  @override
  String errorRateLimitedWithSeconds(int seconds) {
    return 'محاولات كثيرة جدًا. حاول مرة أخرى بعد $seconds ثانية.';
  }

  @override
  String get errorServer => 'حدث خطأ من جانبنا. حاول مرة أخرى بعد قليل.';

  @override
  String get errorUnknown => 'حدث خطأ ما.';

  @override
  String get errorMfaCodeInvalid => 'هذا الرمز غير صالح. حاول مرة أخرى.';

  @override
  String get errorMfaChallengeExpired =>
      'انتهت صلاحية خطوة تسجيل الدخول هذه. سجّل الدخول مرة أخرى.';

  @override
  String get errorMfaLocked =>
      'عدد كبير جدًا من الرموز غير الصحيحة. انتظر بضع دقائق ثم حاول مرة أخرى.';

  @override
  String get errorInvalidCredentials =>
      'رقم الهاتف أو البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get errorSessionExpired => 'انتهت صلاحية جلستك. أعد تسجيل الدخول.';

  @override
  String get actionRetry => 'إعادة المحاولة';

  @override
  String get offlineBannerMessage =>
      'أنت غير متصل بالإنترنت. قد تكون بعض المعلومات غير محدثة.';

  @override
  String get missionMapTitle => 'الخريطة';

  @override
  String get missionMapBackToDetails => 'التفاصيل';

  @override
  String get missionMapNextActionOtp => 'اطلب رمز التسليم لإنهاء هذه التوصيلة';

  @override
  String get mobilityMapTitle => 'الخريطة';

  @override
  String get homeContinueDelivery => 'متابعة التوصيلة النشطة';

  @override
  String get homeContinueRide => 'متابعة الرحلة النشطة';

  @override
  String get homeTrackingIdle => 'لا يوجد تتبع - غير متصل';

  @override
  String get homeTrackingPermissionNeeded => 'إذن الموقع مطلوب للتتبع';

  @override
  String get deliveryHistoryTitle => 'سجل التوصيلات';

  @override
  String get deliveryHistoryEmpty => 'لا توجد توصيلات مكتملة بعد';

  @override
  String get locationPermissionRationale =>
      'يحتاج نوكي للسائقين إلى موقعك لعرضه على الخريطة أثناء توصيلة أو رحلة نشطة.';

  @override
  String get locationGrantAction => 'السماح بالوصول إلى الموقع';

  @override
  String get locationDeniedForever =>
      'تم رفض الوصول إلى الموقع نهائيًا. فعّله من الإعدادات لاستخدام الخريطة.';

  @override
  String get locationServiceDisabled =>
      'خدمات الموقع معطّلة على هذا الجهاز. فعّلها لاستخدام الخريطة.';

  @override
  String get locationOpenSettings => 'فتح الإعدادات';

  @override
  String get locationErrorGeneric => 'تعذّرت قراءة حالة إذن الموقع.';

  @override
  String get mapGpsLive => 'نظام GPS نشط';

  @override
  String get mapGpsLocating => 'جارٍ تحديد موقع السائق';

  @override
  String get mapGpsUnavailable => 'الموقع غير متاح';

  @override
  String get mapGpsDisabled => 'تم تعطيل GPS';

  @override
  String get mapRecenterAction => 'إعادة التوسيط';

  @override
  String get mapNotConfigured => 'الخريطة غير مهيأة لهذا الإصدار من التطبيق';

  @override
  String get navigationRouteUnavailable => 'الطريق غير متاح حاليًا.';

  @override
  String get navigationRetryAction => 'إعادة المحاولة';

  @override
  String navigationEtaLabel(String time) {
    return 'الوصول المقدر الساعة $time';
  }

  @override
  String navigationDistanceRemainingLabel(String distance) {
    return '$distance متبقية';
  }

  @override
  String navigationNextManeuverLabel(String distance, String instruction) {
    return 'خلال $distance: $instruction';
  }

  @override
  String homeMapServiceZone(String zone) {
    return 'منطقة الخدمة: $zone';
  }

  @override
  String get homeMapPositionLive => 'الموقع المباشر عبر GPS';

  @override
  String get homeMapWaitingGps => 'بانتظار إشارة GPS';

  @override
  String get locationOpenLocationSettings => 'تفعيل GPS';

  @override
  String get profileStatusNotEnabled => 'غير مفعّل';

  @override
  String get profileStatusUnavailable => 'غير متاح';

  @override
  String get workFeedFilterTaxi => 'تاكسي';

  @override
  String get workFeedFilterTaxiMoto => 'تاكسي موتو';

  @override
  String get workFeedFilterParcel => 'طرود';

  @override
  String get workFeedFilterCargo => 'شحن';

  @override
  String get workFeedFilterEmptyTitle => 'لا توجد عناصر مطابقة لهذا الفلتر';

  @override
  String get workFeedFilterReset => 'عرض الكل';

  @override
  String get workFeedAccessUnavailableTitle => 'قائمة العمل غير متاحة';

  @override
  String get workFeedAccessUnavailableBody =>
      'ليس لدى حسابك صلاحية الوصول إلى قائمة العمل في هذه الجهة.';

  @override
  String get deliveryHistoryUnavailableTitle => 'سجل التوصيلات غير متاح';

  @override
  String get deliveryHistoryUnavailableBody =>
      'خدمة التوصيل غير مفعّلة في ملف السائق الخاص بك لهذه الجهة.';

  @override
  String get mobilityHistoryUnavailableTitle => 'سجل التنقل غير متاح';

  @override
  String get mobilityHistoryUnavailableBody =>
      'سجل رحلات التنقل المكتملة غير متاح بعد لحسابك على هذا الخادم.';

  @override
  String get navEarnings => 'الأرباح';

  @override
  String get navGoals => 'الأهداف';

  @override
  String get goalsTitle => 'الأهداف والتقدم';

  @override
  String get goalsLevelSectionTitle => 'المستوى';

  @override
  String get goalsMaxLevelReached => 'تم الوصول إلى أعلى مستوى';

  @override
  String goalsRidesToNextLevelLabel(String count) {
    return '$count رحلة حتى المستوى التالي';
  }

  @override
  String get goalsDailyGoalLabel => 'هدف اليوم';

  @override
  String get goalsWeeklyGoalLabel => 'هدف الأسبوع';

  @override
  String get goalsEarningsProgressLabel => 'الأرباح';

  @override
  String get goalsRidesProgressLabel => 'الرحلات';

  @override
  String get goalsNoGoalConfigured => 'لا يوجد هدف محدد حاليًا.';

  @override
  String get goalsBadgesSectionTitle => 'الأوسمة والإنجازات';

  @override
  String get goalsNoBadgesYet =>
      'لم تحصل على أي وسام بعد. استمر في تقديم خدمة ممتازة!';

  @override
  String get badgePunctuality => 'الانضباط بالمواعيد';

  @override
  String get badgeSatisfaction => 'رضا العميل';

  @override
  String get badgeResponsibleDriving => 'القيادة المسؤولة';

  @override
  String get badgeReliability => 'الموثوقية';

  @override
  String get levelNewDriver => 'سائق جديد';

  @override
  String get levelBronze => 'برونزي';

  @override
  String get levelSilver => 'فضي';

  @override
  String get levelGold => 'ذهبي';

  @override
  String get levelPlatinum => 'بلاتيني';

  @override
  String get levelChampion => 'بطل NOKI';

  @override
  String get homeCockpitEarningsTodayLabel => 'أرباح اليوم';

  @override
  String get homeCockpitRidesTodayLabel => 'الرحلات المكتملة';

  @override
  String get homeCockpitBalanceLabel => 'الرصيد المتاح';

  @override
  String get homeCockpitLastRideLabel => 'آخر رحلة';

  @override
  String get homeCockpitNoRideYetLabel => 'لا توجد رحلة بعد';

  @override
  String get earningsTodayLabel => 'اليوم';

  @override
  String get earningsWeekLabel => 'هذا الأسبوع';

  @override
  String get earningsMonthLabel => 'هذا الشهر';

  @override
  String get earningsTitle => 'الأرباح والمحفظة';

  @override
  String get earningsAvailableLabel => 'المتاح';

  @override
  String get earningsPendingLabel => 'قيد الانتظار';

  @override
  String get earningsPaidLabel => 'المدفوع';

  @override
  String get earningsOnHoldLabel => 'المعلّق';

  @override
  String get earningsZeroHint => 'رصيدك المؤكد حالياً هو 0.';

  @override
  String get earningsUnavailableTitle => 'المحفظة غير متاحة';

  @override
  String get earningsUnavailableBody =>
      'بيانات الأرباح والمحفظة غير متاحة بعد على هذا الخادم.';

  @override
  String earningsRulesMissingNotice(String services) {
    return 'قاعدة الأجر بانتظار الاعتماد للخدمات التالية: $services';
  }

  @override
  String get earningsTabMissions => 'أرباح المهام';

  @override
  String get earningsTabPayouts => 'المدفوعات';

  @override
  String get earningsTabCod => 'الدفع عند الاستلام';

  @override
  String get earningsEmptyMissionsTitle => 'لا توجد أرباح مسجلة';

  @override
  String get earningsEmptyMissionsBody =>
      'ستظهر أرباحك المعتمدة لكل مهمة ورحلة هنا بعملة XAF.';

  @override
  String get earningsEmptyPayoutsTitle => 'لا توجد طلبات دفع';

  @override
  String get earningsEmptyPayoutsBody => 'ستظهر طلبات الدفع وحالتها هنا.';

  @override
  String get earningsEmptyCodTitle => 'لا توجد تحصيلات نقدية';

  @override
  String get earningsEmptyCodBody =>
      'ستظهر المبالغ النقدية المحصّلة لصالح NOKI بشكل منفصل هنا.';

  @override
  String get earningsCodSectionTitle =>
      'تحصيلات الدفع عند الاستلام (منفصلة عن الأرباح)';

  @override
  String get earningsCodToRemitLabel => 'للتوريد';

  @override
  String get earningsCodRemittedLabel => 'تم التوريد';

  @override
  String get earningsCodReconciledLabel => 'تمت التسوية';

  @override
  String get earningsCodSeparationNotice =>
      'المبالغ النقدية المحصّلة لصالح NOKI تُتابع بشكل منفصل ولا تُضاف إلى رصيد أرباحك.';

  @override
  String get earningsRequestPayoutButton => 'طلب دفع';

  @override
  String get earningsPayoutSheetTitle => 'طلب دفع';

  @override
  String get earningsPayoutEligibleAmount => 'المبلغ المؤهل';

  @override
  String get earningsPayoutDestinationLabel => 'وسيلة الاستلام';

  @override
  String get earningsPayoutNoMethod => 'لا توجد وسيلة دفع نشطة مضبوطة';

  @override
  String get earningsPayoutConfirmButton => 'تأكيد الطلب';

  @override
  String get earningsPayoutSuccessMessage =>
      'تم إرسال طلب الدفع لاعتماد قسم المالية.';

  @override
  String get earningsPayoutCancelButton => 'إلغاء الطلب';

  @override
  String get earningsPayoutCancelledMessage =>
      'تم إلغاء طلب الدفع وأصبح المبلغ متاحاً من جديد.';

  @override
  String get earningsPayoutStatusPending => 'بانتظار الاعتماد';

  @override
  String get earningsPayoutStatusApproved => 'معتمد';

  @override
  String get earningsPayoutStatusSent => 'مرسل';

  @override
  String get earningsPayoutStatusPaid => 'مدفوع';

  @override
  String get earningsPayoutStatusOnHold => 'معلّق';

  @override
  String get earningsPayoutStatusFailed => 'فشل';

  @override
  String get earningsPayoutStatusCancelled => 'ملغى';

  @override
  String get earningsObligationStatusOpen => 'متاح';

  @override
  String get earningsObligationStatusAllocated => 'مخصص للدفع';

  @override
  String get earningsObligationStatusSettled => 'مدفوع';

  @override
  String get earningsObligationStatusOnHold => 'معلّق';

  @override
  String get earningsObligationReceivableTag => 'عمولة نقدية';

  @override
  String get earningsCodStatusDeclared => 'للتوريد';

  @override
  String get earningsCodStatusRemitted => 'تم التوريد';

  @override
  String get earningsCodStatusReconciled => 'تمت التسوية';

  @override
  String get earningsCodStatusVoided => 'ملغى';

  @override
  String earningsMissionRefLabel(String ref) {
    return 'المرجع: $ref';
  }

  @override
  String get profileSettingsSectionTitle => 'الإعدادات';

  @override
  String get profileAppearanceLabel => 'المظهر';

  @override
  String get profileAuthorizedServicesLabel => 'الخدمات المصرّح بها';

  @override
  String get profileAvatarSheetTitle => 'صورة الملف الشخصي';

  @override
  String get profileAvatarChooseGallery => 'اختيار من المعرض';

  @override
  String get profileAvatarChooseCamera => 'التقاط صورة';

  @override
  String get profileAvatarReplace => 'استبدال الصورة';

  @override
  String get profileAvatarRemove => 'حذف الصورة';

  @override
  String get profileAvatarSave => 'حفظ';

  @override
  String get profileAvatarSavedMessage => 'تم حفظ صورة الملف الشخصي.';

  @override
  String get profileAvatarRemovedMessage => 'تم حذف صورة الملف الشخصي.';

  @override
  String get profileAvatarUnavailableMessage =>
      'إدارة صورة الملف الشخصي غير متاحة بعد على هذا الخادم.';

  @override
  String get profileAvatarEditTooltip => 'تعديل صورة الملف الشخصي';

  @override
  String get settingsPhoneVerificationTitle => 'تأكيد رقم الهاتف';

  @override
  String get settingsPhoneVerificationSubtitle =>
      'تفعيل تسجيل الدخول برقم هاتفك';

  @override
  String get phoneVerificationHeadline => 'تأكيد رقم الهاتف';

  @override
  String get phoneVerificationEnterPhoneSubheadline =>
      'سنرسل رمزًا من 6 أرقام لتأكيد أن هذا الرقم هو رقمك.';

  @override
  String get phoneVerificationSendCode => 'إرسال الرمز';

  @override
  String get phoneVerificationCodeSentMessage =>
      'أدخل الرمز المكوّن من 6 أرقام الذي أرسلناه إليك.';

  @override
  String get phoneVerificationCodeLabel => 'رمز التحقق';

  @override
  String get phoneVerificationCodeRequired => 'أدخل الرمز المكوّن من 6 أرقام.';

  @override
  String get phoneVerificationVerify => 'تحقق';

  @override
  String get phoneVerificationResend => 'إعادة إرسال الرمز';

  @override
  String get phoneVerificationChangeNumber => 'تغيير الرقم';

  @override
  String get phoneVerificationCodeInvalid =>
      'هذا الرمز غير صالح. حاول مرة أخرى.';

  @override
  String get phoneVerificationCodeExpired =>
      'انتهت صلاحية هذا الرمز. اطلب رمزًا جديدًا.';

  @override
  String get phoneVerificationAlreadyOwned =>
      'هذا رقم الهاتف مرتبط بالفعل بحساب آخر.';

  @override
  String get phoneVerificationChangeNotSupported =>
      'رقم هاتفك مؤكد بالفعل ولا يمكن تغييره حاليًا.';

  @override
  String get phoneVerificationSuccessMessage =>
      'تم تأكيد رقم هاتفك. يمكنك الآن تسجيل الدخول به.';

  @override
  String get phoneVerificationDone => 'تم';

  @override
  String get loginRestoreSession => 'استئناف جلستي';

  @override
  String get availabilityLiveBadge => 'مباشر';

  @override
  String get availabilityNotApplicable =>
      'لا توجد حالة تنقل لضبطها في هذا الحساب.';

  @override
  String get availabilityManagedDuringRide =>
      'تتم إدارة الحالة تلقائياً أثناء الرحلة.';

  @override
  String get commonRetry => 'إعادة المحاولة';

  @override
  String get mobilityOfferDeclinedMessage => 'تم رفض العرض.';

  @override
  String get rideCancelConfirmTitle => 'إلغاء الرحلة؟';

  @override
  String get rideCancelConfirmBody =>
      'تم قبول هذه الرحلة بالفعل. لا يمكن التراجع عن الإلغاء.';

  @override
  String get rideCancelKeepCta => 'الاحتفاظ بالرحلة';

  @override
  String get profileAvatarAccessDenied =>
      'تم رفض الوصول إلى الكاميرا أو الصور. اسمح به من الإعدادات.';

  @override
  String get workFeedStatusOffer => 'عرض';

  @override
  String get backgroundGpsNoticeTitle => 'NOKI Driver: التتبع مفعّل';

  @override
  String get backgroundGpsNoticeText =>
      'تتم مشاركة موقعك أثناء الرحلة أو التوصيل الحالي.';

  @override
  String get settingsBackgroundGpsTitle => 'التتبع في الخلفية';

  @override
  String get settingsBackgroundGpsBody =>
      'مشاركة موقعي عندما يكون التطبيق في الخلفية، فقط أثناء رحلة أو توصيل. يستهلك طاقة أكبر.';

  @override
  String get mapDriverMarker => 'موقعك';

  @override
  String get mapPickupMarker => 'نقطة الاستلام';

  @override
  String get mapDestinationMarker => 'الوجهة';
}
