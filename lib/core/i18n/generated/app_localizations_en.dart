// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NOKI Driver';

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginPhoneLabel => 'Phone number';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get loginSubmitting => 'Signing in…';

  @override
  String get loginEmailRequired => 'Enter your email address';

  @override
  String get loginEmailInvalid => 'Enter a valid email address';

  @override
  String get loginPhoneRequired => 'Enter your phone number';

  @override
  String get loginPhoneInvalid => 'Enter a valid phone number for this country';

  @override
  String get loginUseEmailInstead => 'Use e-mail instead';

  @override
  String get loginUsePhoneInstead => 'Use phone number instead';

  @override
  String get loginPasswordRequired => 'Enter your password';

  @override
  String get loginShowPassword => 'Show password';

  @override
  String get loginHidePassword => 'Hide password';

  @override
  String get loginHeadline => 'Sign in to NOKI Driver';

  @override
  String get loginSubheadline =>
      'Use the account provided by your organization.';

  @override
  String get mfaEnrollHeadline => 'Set up two-factor authentication';

  @override
  String get mfaEnrollInstructions =>
      'Your account requires an extra security step. Open an authenticator app (such as Google Authenticator or Authy) and add this account using the key below.';

  @override
  String get mfaEnrollSecretLabel => 'Setup key';

  @override
  String get mfaEnrollCopySecret => 'Copy';

  @override
  String get mfaEnrollSecretCopied => 'Setup key copied';

  @override
  String get mfaEnrollCodeLabel => '6-digit code';

  @override
  String get mfaEnrollCodeRequired =>
      'Enter the 6-digit code from your authenticator app';

  @override
  String get mfaEnrollCodeInvalidFormat =>
      'Enter the 6 digits shown in your app';

  @override
  String get mfaEnrollSubmit => 'Confirm';

  @override
  String get mfaEnrollLoadingSecret => 'Preparing two-factor setup…';

  @override
  String get mfaRecoveryCodesHeadline => 'Save your recovery codes';

  @override
  String get mfaRecoveryCodesWarning =>
      'Each code can be used once if you ever lose access to your authenticator app. They will not be shown again - save them somewhere safe now.';

  @override
  String get mfaRecoveryCodesCopyAll => 'Copy all';

  @override
  String get mfaRecoveryCodesCopied => 'Recovery codes copied';

  @override
  String get mfaRecoveryCodesAcknowledge => 'I\'ve saved these codes';

  @override
  String get mfaVerifyHeadline => 'Enter your authenticator code';

  @override
  String get mfaVerifyInstructions =>
      'Open your authenticator app and enter the current code.';

  @override
  String get mfaVerifyCodeLabel => '6-digit code';

  @override
  String get mfaVerifyCodeRequired =>
      'Enter the 6-digit code from your authenticator app';

  @override
  String get mfaVerifySubmit => 'Verify';

  @override
  String get mfaVerifyUseRecoveryCode => 'Use a recovery code instead';

  @override
  String get mfaVerifyUseAuthenticatorCode =>
      'Use my authenticator code instead';

  @override
  String get mfaVerifyRecoveryCodeLabel => 'Recovery code';

  @override
  String get mfaVerifyRecoveryCodeRequired =>
      'Enter one of your recovery codes';

  @override
  String get navHome => 'Home';

  @override
  String get navWork => 'Work';

  @override
  String get navActivity => 'Activity';

  @override
  String get navProfile => 'Profile';

  @override
  String homeGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeNoVehicle => 'No vehicle assigned yet';

  @override
  String get homeVehicleLabel => 'Assigned vehicle';

  @override
  String get homeCountryLabel => 'Country';

  @override
  String get homeCapabilitiesLabel => 'Services';

  @override
  String get homeNoServices => 'No services yet';

  @override
  String get homeWorkFeedSummaryTitle => 'Work feed';

  @override
  String homeWorkFeedSummaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open work items',
      one: '1 open work item',
      zero: 'No open work items',
    );
    return '$_temp0';
  }

  @override
  String get vehiclesTitle => 'Vehicles';

  @override
  String get vehiclesEmpty => 'No vehicles on your profile yet';

  @override
  String get vehiclesEmptyBody =>
      'Vehicles assigned to you by your organization will appear here.';

  @override
  String get vehicleTypeCar => 'Car';

  @override
  String get vehicleTypeMotorcycle => 'Motorcycle';

  @override
  String get vehicleStatusPendingValidation => 'Pending validation';

  @override
  String get vehicleStatusActive => 'Active';

  @override
  String get vehicleStatusSuspended => 'Suspended';

  @override
  String get vehicleStatusRetired => 'Retired';

  @override
  String get vehiclePlateLabel => 'Plate';

  @override
  String get availabilityTitle => 'Availability';

  @override
  String get availabilityStatusOffline => 'Offline';

  @override
  String get availabilityStatusAvailable => 'Available';

  @override
  String get availabilityStatusBusy => 'Busy';

  @override
  String get availabilityUpdating => 'Updating…';

  @override
  String get availabilityUpdateFailed => 'Could not update your availability';

  @override
  String availabilityActiveMissions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active deliveries',
      one: '1 active delivery',
      zero: 'No active deliveries',
    );
    return '$_temp0';
  }

  @override
  String availabilityActiveRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active rides',
      one: '1 active ride',
      zero: 'No active rides',
    );
    return '$_temp0';
  }

  @override
  String availabilityPendingOffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending ride offers',
      one: '1 pending ride offer',
      zero: 'No pending ride offers',
    );
    return '$_temp0';
  }

  @override
  String get workFeedTitle => 'Work feed';

  @override
  String get workFeedEmpty => 'Nothing assigned right now';

  @override
  String get workFeedEmptyBody =>
      'New delivery missions and ride offers will appear here as soon as they are assigned to you.';

  @override
  String get workFeedTypeDelivery => 'Delivery';

  @override
  String get workFeedTypeRide => 'Ride';

  @override
  String get workFeedFilterAll => 'All';

  @override
  String get workFeedFilterDelivery => 'Delivery';

  @override
  String get workFeedFilterRides => 'Rides';

  @override
  String get workFeedFilterActive => 'Active';

  @override
  String get workFeedFilterPending => 'Pending';

  @override
  String deliveryCodBadge(String amount) {
    return 'COD: $amount';
  }

  @override
  String get financeAmountToCollectLabel => 'Amount to collect';

  @override
  String get financeAmountToCollectHint =>
      'Collect this amount from the customer before completing the delivery.';

  @override
  String get financeCodSafetyNotice =>
      'This cash belongs to NOKI until it is reconciled. It is not driver earnings.';

  @override
  String get financeEstimatedFareLabel => 'Estimated fare';

  @override
  String get financeEstimatedFareHint =>
      'Shown as operational ride context, not a settled driver payout.';

  @override
  String get missionDetailTitle => 'Mission';

  @override
  String get missionSectionPickup => 'Pickup';

  @override
  String get missionSectionDropoff => 'Drop-off';

  @override
  String get missionSectionFinancial => 'Financial';

  @override
  String get missionSectionMission => 'Mission';

  @override
  String get missionSectionEvidence => 'Handoff verification';

  @override
  String get missionSectionIncidents => 'Incidents';

  @override
  String get missionSectionNotAvailable => 'Not available for this mission';

  @override
  String get missionCallAction => 'Call';

  @override
  String get missionNavigateAction => 'Navigate';

  @override
  String get missionFinancialCodLabel => 'Cash on delivery';

  @override
  String get missionFinancialNoCurrency =>
      'Currency code not available for this amount';

  @override
  String missionLineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get missionTimestampAssigned => 'Assigned';

  @override
  String get missionTimestampOutForDelivery => 'Out for delivery';

  @override
  String get missionTimestampDelivered => 'Delivered';

  @override
  String get missionTimestampFailed => 'Failed';

  @override
  String get missionStatusReadyForDispatch => 'Ready for dispatch';

  @override
  String get missionStatusAssigned => 'Assigned';

  @override
  String get missionStatusOutForDelivery => 'Out for delivery';

  @override
  String get missionStatusDelivered => 'Delivered';

  @override
  String get missionStatusFailed => 'Failed';

  @override
  String get missionStatusCancelled => 'Cancelled';

  @override
  String get missionOtpRequestCta => 'Request handoff code';

  @override
  String get missionOtpRequestAgainCta => 'Request a new code';

  @override
  String missionOtpChallengeStatus(String status) {
    return 'Code status: $status';
  }

  @override
  String get missionOtpCodeLabel => '6-digit code';

  @override
  String get missionOtpVerifyCta => 'Verify code';

  @override
  String get missionOtpVerifiedLabel => 'Handoff code verified';

  @override
  String get otpStatusPending => 'Pending';

  @override
  String get otpStatusVerified => 'Verified';

  @override
  String get otpStatusExpired => 'Expired';

  @override
  String get otpStatusLocked => 'Locked';

  @override
  String get otpStatusRevoked => 'Revoked';

  @override
  String get missionCompleteCta => 'Complete mission';

  @override
  String get missionCompleteRequiresOtp =>
      'Verify the handoff code before completing';

  @override
  String get missionCompleteRequiresOutForDelivery =>
      'This mission can be completed once it is out for delivery';

  @override
  String get missionAlreadyCompleted =>
      'This mission has already been completed';

  @override
  String get incidentTypeLabel => 'Incident type';

  @override
  String get incidentTypeDelay => 'Delay';

  @override
  String get incidentTypeVehicleIssue => 'Vehicle issue';

  @override
  String get incidentTypeSafety => 'Safety';

  @override
  String get incidentTypeOther => 'Other';

  @override
  String get incidentStatusOpen => 'Open';

  @override
  String get incidentStatusResolved => 'Resolved';

  @override
  String get incidentCommentLabel => 'Comment (optional)';

  @override
  String get incidentSubmitCta => 'Report incident';

  @override
  String get incidentsEmpty => 'No incidents reported';

  @override
  String get qrEntryTitle => 'Enter QR code';

  @override
  String get qrEntryHint => 'Enter the handoff QR token manually.';

  @override
  String get qrEntryTokenLabel => 'QR token';

  @override
  String get qrEntrySubmitCta => 'Submit';

  @override
  String get qrEntryUseCameraCta => 'Scan with camera';

  @override
  String get qrScanTitle => 'Scan QR code';

  @override
  String get qrScanHint => 'Point your camera at the delivery\'s QR code.';

  @override
  String get qrScanManualEntryCta => 'Enter code manually';

  @override
  String get qrScanPermissionDenied =>
      'Camera access was denied. Enter the code manually instead.';

  @override
  String get qrScanCameraUnavailable =>
      'Camera scanning isn\'t available on this device. Enter the code manually instead.';

  @override
  String get serviceTypeTaxi => 'Taxi';

  @override
  String get serviceTypeTaxiMoto => 'Taxi Moto';

  @override
  String get serviceTypeCourier => 'Courier';

  @override
  String get serviceTypeCargo => 'Cargo';

  @override
  String get vehicleClassVan => 'Van';

  @override
  String get vehicleClassTruckSmall => 'Small truck';

  @override
  String get vehicleClassTruckMedium => 'Medium truck';

  @override
  String get vehicleClassTruckLarge => 'Large truck';

  @override
  String get mobilityCargoSectionTitle => 'Cargo';

  @override
  String get mobilityCargoVehicleRequiredLabel => 'Vehicle required';

  @override
  String get mobilityCargoWeightLabel => 'Weight';

  @override
  String get mobilityCargoQuantityLabel => 'Quantity';

  @override
  String get mobilityCargoDimensionsLabel => 'Dimensions';

  @override
  String get mobilityCargoFragileLabel => 'Fragile';

  @override
  String get mobilityCargoDescriptionLabel => 'Description';

  @override
  String get mobilityOfferLabel => 'Offer';

  @override
  String get mobilityRideLabel => 'Active ride';

  @override
  String get mobilityOfferDetailTitle => 'Ride offer';

  @override
  String get mobilityOfferNoLongerAvailable =>
      'This offer is no longer available';

  @override
  String get mobilityEstimatedFareLabel => 'Estimated fare';

  @override
  String get mobilityAcceptOfferCta => 'Accept offer';

  @override
  String get mobilityOfferExpiresInLabel => 'Expires in';

  @override
  String get mobilityOfferExpiredLabel => 'Offer expired';

  @override
  String get mobilityDriverNetLabel => 'Your earning';

  @override
  String get mobilityCommissionLabel => 'NOKI commission';

  @override
  String get mobilityDistanceToPickupLabel => 'Distance to customer';

  @override
  String get mobilityTripDistanceLabel => 'Trip distance';

  @override
  String get mobilityEtaLabel => 'Estimated duration';

  @override
  String get mobilityPaymentMethodLabel => 'Payment method';

  @override
  String get mobilityPaymentMethodCash => 'Cash';

  @override
  String get mobilityPaymentMethodMobileMoney => 'Mobile Money';

  @override
  String get mobilityRefuseOfferCta => 'Decline';

  @override
  String get mobilityOfferDeclineConfirmTitle => 'Decline this ride?';

  @override
  String get mobilityOfferDeclineConfirmBody =>
      'You will never be penalized for declining an unsafe or unsuitable ride.';

  @override
  String get mobilityOfferDeclineConfirmCta => 'Yes, decline';

  @override
  String get mobilityRideDetailTitle => 'Ride';

  @override
  String get mobilityFareLabel => 'Fare';

  @override
  String get mobilityTimelineTitle => 'Timeline';

  @override
  String get mobilityRideNoActionsAvailable =>
      'No actions available for this ride right now';

  @override
  String get rideStatusDriverAssigned => 'Assigned';

  @override
  String get rideStatusDriverEnRoute => 'Driver en route';

  @override
  String get rideStatusDriverArrived => 'Driver arrived';

  @override
  String get rideStatusInProgress => 'In progress';

  @override
  String get rideStatusCompleted => 'Completed';

  @override
  String get rideStatusCancelled => 'Cancelled';

  @override
  String get rideActionMarkEnRoute => 'Mark en route';

  @override
  String get rideActionMarkArrived => 'Mark arrived';

  @override
  String get rideActionStart => 'Start ride';

  @override
  String get rideActionComplete => 'Complete ride';

  @override
  String get rideActionCancel => 'Cancel ride';

  @override
  String get mobilityIncidentTypeRide => 'Ride';

  @override
  String get mobilityIncidentTypeDriver => 'Driver';

  @override
  String get mobilityIncidentTypeCustomerComplaint => 'Customer complaint';

  @override
  String get mobilityIncidentStatusInProgress => 'In progress';

  @override
  String get mobilityIncidentStatusDismissed => 'Dismissed';

  @override
  String get settingsTitle => 'Profile';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsTheme => 'Appearance';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLogout => 'Sign out';

  @override
  String get settingsLogoutConfirmTitle => 'Sign out?';

  @override
  String get settingsLogoutConfirmBody =>
      'You will need to sign in again to access your work.';

  @override
  String get settingsCancel => 'Cancel';

  @override
  String get settingsAlertsTitle => 'Ride alerts';

  @override
  String get settingsVibrationToggle => 'Vibrate for a new ride';

  @override
  String get settingsVoiceToggle => 'Voice announcement for a new ride';

  @override
  String get profileIdentityEyebrow => 'Driver identity';

  @override
  String get profileNoEmail => 'No contact email available';

  @override
  String get profileOperationalTitle => 'Operational status';

  @override
  String get profileOrganizationTitle => 'Organization';

  @override
  String get profileOrganizationLabel => 'Organization';

  @override
  String get profileVehicleTitle => 'Vehicle and services';

  @override
  String get profileActivationTitle => 'Activation and documents';

  @override
  String get profileDocumentsBackendRequired =>
      'Driver documents and compliance checkpoints require backend support.';

  @override
  String get profileActivityTitle => 'Operational activity';

  @override
  String get profileActivityBody =>
      'Completed deliveries and Mobility rides are both available today.';

  @override
  String get profileNotificationsBackendRequired =>
      'A dedicated notifications center requires backend support.';

  @override
  String get profilePreferencesTitle => 'Preferences';

  @override
  String get profileOpenVehicles => 'Open vehicles';

  @override
  String get profileOpenHistory => 'Open delivery history';

  @override
  String get profileOpenMobilityHistory => 'Open Mobility history';

  @override
  String get mobilityHistoryTitle => 'Mobility history';

  @override
  String get mobilityHistoryEmpty => 'No completed Mobility rides yet';

  @override
  String get profileVehicleUnavailable => 'No vehicle assigned yet';

  @override
  String get profileStatusDelivery => 'Delivery';

  @override
  String get profileStatusMobility => 'Mobility';

  @override
  String get profileStatusAvailability => 'Availability';

  @override
  String get profileStatusOnboarding => 'Onboarding';

  @override
  String get profileStatusActive => 'Active';

  @override
  String get profileStatusInactive => 'Inactive';

  @override
  String get profileStatusSuspended => 'Suspended';

  @override
  String get profileStatusOffline => 'Offline';

  @override
  String get profileStatusAvailable => 'Available';

  @override
  String get profileStatusBusy => 'Busy';

  @override
  String get profileStatusDraft => 'Draft';

  @override
  String get profileStatusSubmitted => 'Submitted';

  @override
  String get profileStatusUnderReview => 'Under review';

  @override
  String get profileStatusApproved => 'Approved';

  @override
  String get profileStatusRejected => 'Rejected';

  @override
  String get accessDeniedTitle => 'This account cannot use NOKI Driver';

  @override
  String get accessDeniedBody =>
      'Your account is not registered as a driver in any organization. Contact your organization if you believe this is an error.';

  @override
  String get accessDeniedSignOut => 'Sign out';

  @override
  String get errorNetwork =>
      'No connection. Check your internet and try again.';

  @override
  String get errorTimeout => 'The server took too long to respond. Try again.';

  @override
  String get errorUnauthenticated => 'Your session has expired. Sign in again.';

  @override
  String get errorForbidden => 'You don\'t have access to this.';

  @override
  String get errorNotFound => 'We couldn\'t find that.';

  @override
  String get errorValidation => 'Some information is not valid.';

  @override
  String get errorConflict =>
      'This couldn\'t be completed because of a conflicting change.';

  @override
  String get errorRateLimited =>
      'Too many attempts. Wait a moment and try again.';

  @override
  String errorRateLimitedWithSeconds(int seconds) {
    return 'Too many attempts. Try again in ${seconds}s.';
  }

  @override
  String get errorServer =>
      'Something went wrong on our side. Try again shortly.';

  @override
  String get errorUnknown => 'Something went wrong.';

  @override
  String get errorMfaCodeInvalid => 'That code isn\'t valid. Try again.';

  @override
  String get errorMfaChallengeExpired =>
      'This sign-in step expired. Sign in again.';

  @override
  String get errorMfaLocked =>
      'Too many incorrect codes. Wait a few minutes and try again.';

  @override
  String get errorInvalidCredentials =>
      'Incorrect phone number/email or password.';

  @override
  String get errorSessionExpired => 'Your session has expired. Sign in again.';

  @override
  String get actionRetry => 'Retry';

  @override
  String get offlineBannerMessage =>
      'You\'re offline. Some information may be out of date.';

  @override
  String get missionMapTitle => 'Map';

  @override
  String get missionMapBackToDetails => 'Details';

  @override
  String get missionMapNextActionOtp =>
      'Request the handoff code to complete this delivery';

  @override
  String get mobilityMapTitle => 'Map';

  @override
  String get homeContinueDelivery => 'Continue active delivery';

  @override
  String get homeContinueRide => 'Continue active ride';

  @override
  String get homeTrackingIdle => 'Not tracking - offline';

  @override
  String get homeTrackingPermissionNeeded =>
      'Location permission needed for tracking';

  @override
  String get deliveryHistoryTitle => 'Delivery history';

  @override
  String get deliveryHistoryEmpty => 'No completed deliveries yet';

  @override
  String get locationPermissionRationale =>
      'NOKI Driver needs your location to show it on the map during an active delivery or ride.';

  @override
  String get locationGrantAction => 'Allow location access';

  @override
  String get locationDeniedForever =>
      'Location access was permanently denied. Enable it in Settings to use the map.';

  @override
  String get locationServiceDisabled =>
      'Location services are turned off on this device. Enable them to use the map.';

  @override
  String get locationOpenSettings => 'Open settings';

  @override
  String get locationErrorGeneric =>
      'Could not read the location permission state.';

  @override
  String get mapGpsLive => 'GPS live';

  @override
  String get mapGpsLocating => 'Locating driver';

  @override
  String get mapGpsUnavailable => 'Location unavailable';

  @override
  String get mapGpsDisabled => 'GPS disabled';

  @override
  String get mapRecenterAction => 'Recenter';

  @override
  String get mapNotConfigured =>
      'Map not configured for this version of the app';

  @override
  String get navigationRouteUnavailable => 'Route unavailable right now.';

  @override
  String get navigationRetryAction => 'Retry';

  @override
  String navigationEtaLabel(String time) {
    return 'Estimated arrival at $time';
  }

  @override
  String navigationDistanceRemainingLabel(String distance) {
    return '$distance remaining';
  }

  @override
  String navigationNextManeuverLabel(String distance, String instruction) {
    return 'In $distance: $instruction';
  }

  @override
  String homeMapServiceZone(String zone) {
    return 'Service area: $zone';
  }

  @override
  String get homeMapPositionLive => 'Live GPS position';

  @override
  String get homeMapWaitingGps => 'Waiting for GPS fix';

  @override
  String get locationOpenLocationSettings => 'Enable GPS';

  @override
  String get profileStatusNotEnabled => 'Not enabled';

  @override
  String get profileStatusUnavailable => 'Unavailable';

  @override
  String get workFeedFilterTaxi => 'Taxi';

  @override
  String get workFeedFilterTaxiMoto => 'Taxi Moto';

  @override
  String get workFeedFilterParcel => 'Parcel';

  @override
  String get workFeedFilterCargo => 'Cargo';

  @override
  String get workFeedFilterEmptyTitle => 'No matching items';

  @override
  String get workFeedFilterReset => 'Show all';

  @override
  String get workFeedAccessUnavailableTitle => 'Work feed unavailable';

  @override
  String get workFeedAccessUnavailableBody =>
      'Your account does not have access to this work feed in this organization.';

  @override
  String get deliveryHistoryUnavailableTitle => 'Delivery history unavailable';

  @override
  String get deliveryHistoryUnavailableBody =>
      'Delivery missions are not enabled on your driver profile for this organization.';

  @override
  String get mobilityHistoryUnavailableTitle => 'Mobility history unavailable';

  @override
  String get mobilityHistoryUnavailableBody =>
      'Completed Mobility ride history is not yet available for your account on this server.';

  @override
  String get navEarnings => 'Earnings';

  @override
  String get navGoals => 'Goals';

  @override
  String get goalsTitle => 'Goals and progress';

  @override
  String get goalsLevelSectionTitle => 'Level';

  @override
  String get goalsMaxLevelReached => 'Maximum level reached';

  @override
  String goalsRidesToNextLevelLabel(String count) {
    return '$count rides to the next level';
  }

  @override
  String get goalsDailyGoalLabel => 'Today\'s goal';

  @override
  String get goalsWeeklyGoalLabel => 'This week\'s goal';

  @override
  String get goalsEarningsProgressLabel => 'Earnings';

  @override
  String get goalsRidesProgressLabel => 'Rides';

  @override
  String get goalsNoGoalConfigured => 'No goal configured yet.';

  @override
  String get goalsBadgesSectionTitle => 'Badges and achievements';

  @override
  String get goalsNoBadgesYet =>
      'No badge earned yet. Keep up the great service!';

  @override
  String get badgePunctuality => 'Punctuality';

  @override
  String get badgeSatisfaction => 'Customer satisfaction';

  @override
  String get badgeResponsibleDriving => 'Responsible driving';

  @override
  String get badgeReliability => 'Reliability';

  @override
  String get levelNewDriver => 'New driver';

  @override
  String get levelBronze => 'Bronze';

  @override
  String get levelSilver => 'Silver';

  @override
  String get levelGold => 'Gold';

  @override
  String get levelPlatinum => 'Platinum';

  @override
  String get levelChampion => 'NOKI Champion';

  @override
  String get homeCockpitEarningsTodayLabel => 'Today\'s earnings';

  @override
  String get homeCockpitRidesTodayLabel => 'Completed rides';

  @override
  String get homeCockpitBalanceLabel => 'Available balance';

  @override
  String get homeCockpitLastRideLabel => 'Last ride';

  @override
  String get homeCockpitNoRideYetLabel => 'No ride yet';

  @override
  String get earningsTodayLabel => 'Today';

  @override
  String get earningsWeekLabel => 'This week';

  @override
  String get earningsMonthLabel => 'This month';

  @override
  String get earningsTitle => 'Earnings & wallet';

  @override
  String get earningsAvailableLabel => 'Available';

  @override
  String get earningsPendingLabel => 'Pending';

  @override
  String get earningsPaidLabel => 'Paid';

  @override
  String get earningsOnHoldLabel => 'On hold';

  @override
  String get earningsZeroHint => 'Your verified balance is currently 0.';

  @override
  String get earningsUnavailableTitle => 'Wallet unavailable';

  @override
  String get earningsUnavailableBody =>
      'Driver earnings and wallet data are not yet available on this server.';

  @override
  String earningsRulesMissingNotice(String services) {
    return 'Remuneration rule pending approval for: $services';
  }

  @override
  String get earningsTabMissions => 'Mission earnings';

  @override
  String get earningsTabPayouts => 'Payouts';

  @override
  String get earningsTabCod => 'COD';

  @override
  String get earningsEmptyMissionsTitle => 'No earnings recorded yet';

  @override
  String get earningsEmptyMissionsBody =>
      'Your approved earnings per mission and ride will appear here in XAF.';

  @override
  String get earningsEmptyPayoutsTitle => 'No payout requests yet';

  @override
  String get earningsEmptyPayoutsBody =>
      'Your payout requests and settlements will appear here with live status.';

  @override
  String get earningsEmptyCodTitle => 'No COD collections';

  @override
  String get earningsEmptyCodBody =>
      'Cash collected on behalf of NOKI will appear separately here.';

  @override
  String get earningsCodSectionTitle =>
      'COD collections (separate from earnings)';

  @override
  String get earningsCodToRemitLabel => 'To remit';

  @override
  String get earningsCodRemittedLabel => 'Remitted';

  @override
  String get earningsCodReconciledLabel => 'Reconciled';

  @override
  String get earningsCodSeparationNotice =>
      'COD cash collected for NOKI is tracked separately and is never added to your driver earnings balance.';

  @override
  String get earningsRequestPayoutButton => 'Request payout';

  @override
  String get earningsPayoutSheetTitle => 'Request payout';

  @override
  String get earningsPayoutEligibleAmount => 'Eligible amount';

  @override
  String get earningsPayoutDestinationLabel => 'Payout destination';

  @override
  String get earningsPayoutNoMethod => 'No active payout method configured';

  @override
  String get earningsPayoutConfirmButton => 'Confirm payout request';

  @override
  String get earningsPayoutSuccessMessage =>
      'Payout request submitted for Finance approval.';

  @override
  String get earningsPayoutCancelButton => 'Cancel request';

  @override
  String get earningsPayoutCancelledMessage =>
      'Payout request cancelled. The amount is available again.';

  @override
  String get earningsPayoutStatusPending => 'Pending approval';

  @override
  String get earningsPayoutStatusApproved => 'Approved';

  @override
  String get earningsPayoutStatusSent => 'Sent';

  @override
  String get earningsPayoutStatusPaid => 'Paid';

  @override
  String get earningsPayoutStatusOnHold => 'On hold';

  @override
  String get earningsPayoutStatusFailed => 'Failed';

  @override
  String get earningsPayoutStatusCancelled => 'Cancelled';

  @override
  String get earningsObligationStatusOpen => 'Available';

  @override
  String get earningsObligationStatusAllocated => 'Allocated to payout';

  @override
  String get earningsObligationStatusSettled => 'Paid';

  @override
  String get earningsObligationStatusOnHold => 'On hold';

  @override
  String get earningsObligationReceivableTag => 'Cash commission';

  @override
  String get earningsCodStatusDeclared => 'To remit';

  @override
  String get earningsCodStatusRemitted => 'Remitted';

  @override
  String get earningsCodStatusReconciled => 'Reconciled';

  @override
  String get earningsCodStatusVoided => 'Voided';

  @override
  String earningsMissionRefLabel(String ref) {
    return 'Reference: $ref';
  }

  @override
  String get profileSettingsSectionTitle => 'Settings';

  @override
  String get profileAppearanceLabel => 'Appearance';

  @override
  String get profileAuthorizedServicesLabel => 'Authorized services';

  @override
  String get profileAvatarSheetTitle => 'Profile photo';

  @override
  String get profileAvatarChooseGallery => 'Choose from gallery';

  @override
  String get profileAvatarChooseCamera => 'Take a photo';

  @override
  String get profileAvatarReplace => 'Replace photo';

  @override
  String get profileAvatarRemove => 'Remove photo';

  @override
  String get profileAvatarSave => 'Save';

  @override
  String get profileAvatarSavedMessage => 'Profile photo saved.';

  @override
  String get profileAvatarRemovedMessage => 'Profile photo removed.';

  @override
  String get profileAvatarUnavailableMessage =>
      'Profile photo management is not yet available on this server.';

  @override
  String get profileAvatarEditTooltip => 'Edit profile photo';

  @override
  String get settingsPhoneVerificationTitle => 'Verify phone number';

  @override
  String get settingsPhoneVerificationSubtitle =>
      'Enable signing in with your phone number';

  @override
  String get phoneVerificationHeadline => 'Verify phone number';

  @override
  String get phoneVerificationEnterPhoneSubheadline =>
      'We will send a 6-digit code to confirm this number is yours.';

  @override
  String get phoneVerificationSendCode => 'Send code';

  @override
  String get phoneVerificationCodeSentMessage =>
      'Enter the 6-digit code we just sent you.';

  @override
  String get phoneVerificationCodeLabel => 'Verification code';

  @override
  String get phoneVerificationCodeRequired => 'Enter the 6-digit code.';

  @override
  String get phoneVerificationVerify => 'Verify';

  @override
  String get phoneVerificationResend => 'Resend code';

  @override
  String get phoneVerificationChangeNumber => 'Change number';

  @override
  String get phoneVerificationCodeInvalid =>
      'That code isn\'t valid. Try again.';

  @override
  String get phoneVerificationCodeExpired =>
      'This code expired. Request a new one.';

  @override
  String get phoneVerificationAlreadyOwned =>
      'This phone number is already linked to another account.';

  @override
  String get phoneVerificationChangeNotSupported =>
      'Your phone number is already verified and can\'t be changed yet.';

  @override
  String get phoneVerificationSuccessMessage =>
      'Your phone number is verified. You can now sign in with it.';

  @override
  String get phoneVerificationDone => 'Done';

  @override
  String get loginRestoreSession => 'Resume my session';

  @override
  String get availabilityLiveBadge => 'LIVE';

  @override
  String get availabilityNotApplicable =>
      'No Mobility status to set for this account.';

  @override
  String get availabilityManagedDuringRide =>
      'Status is managed automatically during a ride.';

  @override
  String get commonRetry => 'Retry';

  @override
  String get mobilityOfferDeclinedMessage => 'Offer declined.';

  @override
  String get rideCancelConfirmTitle => 'Cancel the ride?';

  @override
  String get rideCancelConfirmBody =>
      'This ride is already accepted. Cancelling cannot be undone.';

  @override
  String get rideCancelKeepCta => 'Keep the ride';

  @override
  String get profileAvatarAccessDenied =>
      'Camera or photo access was refused. Allow it in Settings.';

  @override
  String get workFeedStatusOffer => 'Offer';

  @override
  String get backgroundGpsNoticeTitle => 'NOKI Driver: tracking on';

  @override
  String get backgroundGpsNoticeText =>
      'Your location is shared during the current ride or delivery.';

  @override
  String get settingsBackgroundGpsTitle => 'Background tracking';

  @override
  String get settingsBackgroundGpsBody =>
      'Share my location while the app is in the background, only during a ride or delivery. Uses more battery.';

  @override
  String get mapDriverMarker => 'Your position';

  @override
  String get mapPickupMarker => 'Pickup point';

  @override
  String get mapDestinationMarker => 'Destination';
}
