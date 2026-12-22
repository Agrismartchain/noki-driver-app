// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'NOKI Chauffeur';

  @override
  String get loginEmailLabel => 'E-mail';

  @override
  String get loginPhoneLabel => 'Numéro de téléphone';

  @override
  String get loginPasswordLabel => 'Mot de passe';

  @override
  String get loginSubmit => 'Se connecter';

  @override
  String get loginSubmitting => 'Connexion…';

  @override
  String get loginEmailRequired => 'Saisissez votre adresse e-mail';

  @override
  String get loginEmailInvalid => 'Saisissez une adresse e-mail valide';

  @override
  String get loginPhoneRequired => 'Saisissez votre numéro de téléphone';

  @override
  String get loginPhoneInvalid =>
      'Saisissez un numéro de téléphone valide pour ce pays';

  @override
  String get loginUseEmailInstead => 'Utiliser l’e-mail à la place';

  @override
  String get loginUsePhoneInstead =>
      'Utiliser le numéro de téléphone à la place';

  @override
  String get loginPasswordRequired => 'Saisissez votre mot de passe';

  @override
  String get loginShowPassword => 'Afficher le mot de passe';

  @override
  String get loginHidePassword => 'Masquer le mot de passe';

  @override
  String get loginHeadline => 'Connexion à NOKI Chauffeur';

  @override
  String get loginSubheadline =>
      'Utilisez le compte fourni par votre organisation.';

  @override
  String get mfaEnrollHeadline =>
      'Configurer l\'authentification à deux facteurs';

  @override
  String get mfaEnrollInstructions =>
      'Votre compte nécessite une étape de sécurité supplémentaire. Ouvrez une application d\'authentification (comme Google Authenticator ou Authy) et ajoutez ce compte avec la clé ci-dessous.';

  @override
  String get mfaEnrollSecretLabel => 'Clé de configuration';

  @override
  String get mfaEnrollCopySecret => 'Copier';

  @override
  String get mfaEnrollSecretCopied => 'Clé de configuration copiée';

  @override
  String get mfaEnrollCodeLabel => 'Code à 6 chiffres';

  @override
  String get mfaEnrollCodeRequired =>
      'Saisissez le code à 6 chiffres de votre application d\'authentification';

  @override
  String get mfaEnrollCodeInvalidFormat =>
      'Saisissez les 6 chiffres affichés dans votre application';

  @override
  String get mfaEnrollSubmit => 'Confirmer';

  @override
  String get mfaEnrollLoadingSecret => 'Préparation de la configuration…';

  @override
  String get mfaRecoveryCodesHeadline =>
      'Enregistrez vos codes de récupération';

  @override
  String get mfaRecoveryCodesWarning =>
      'Chaque code ne peut être utilisé qu\'une fois, si vous perdez un jour l\'accès à votre application d\'authentification. Ils ne seront plus jamais affichés - enregistrez-les en lieu sûr dès maintenant.';

  @override
  String get mfaRecoveryCodesCopyAll => 'Tout copier';

  @override
  String get mfaRecoveryCodesCopied => 'Codes de récupération copiés';

  @override
  String get mfaRecoveryCodesAcknowledge => 'J\'ai enregistré ces codes';

  @override
  String get mfaVerifyHeadline => 'Saisissez votre code d\'authentification';

  @override
  String get mfaVerifyInstructions =>
      'Ouvrez votre application d\'authentification et saisissez le code actuel.';

  @override
  String get mfaVerifyCodeLabel => 'Code à 6 chiffres';

  @override
  String get mfaVerifyCodeRequired =>
      'Saisissez le code à 6 chiffres de votre application d\'authentification';

  @override
  String get mfaVerifySubmit => 'Vérifier';

  @override
  String get mfaVerifyUseRecoveryCode => 'Utiliser un code de récupération';

  @override
  String get mfaVerifyUseAuthenticatorCode =>
      'Utiliser mon code d\'authentification';

  @override
  String get mfaVerifyRecoveryCodeLabel => 'Code de récupération';

  @override
  String get mfaVerifyRecoveryCodeRequired =>
      'Saisissez l\'un de vos codes de récupération';

  @override
  String get navHome => 'Accueil';

  @override
  String get navWork => 'Travail';

  @override
  String get navActivity => 'Activité';

  @override
  String get navProfile => 'Profil';

  @override
  String homeGreeting(String name) {
    return 'Bonjour, $name';
  }

  @override
  String get homeNoVehicle => 'Aucun véhicule assigné pour le moment';

  @override
  String get homeVehicleLabel => 'Véhicule assigné';

  @override
  String get homeCountryLabel => 'Pays';

  @override
  String get homeCapabilitiesLabel => 'Services';

  @override
  String get homeNoServices => 'Aucun service pour le moment';

  @override
  String get homeWorkFeedSummaryTitle => 'Fil de travail';

  @override
  String homeWorkFeedSummaryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches en cours',
      one: '1 tâche en cours',
      zero: 'Aucune tâche en cours',
    );
    return '$_temp0';
  }

  @override
  String get vehiclesTitle => 'Véhicules';

  @override
  String get vehiclesEmpty => 'Aucun véhicule sur votre profil';

  @override
  String get vehiclesEmptyBody =>
      'Les véhicules assignés par votre organisation apparaîtront ici.';

  @override
  String get vehicleTypeCar => 'Voiture';

  @override
  String get vehicleTypeMotorcycle => 'Moto';

  @override
  String get vehicleStatusPendingValidation => 'En attente de validation';

  @override
  String get vehicleStatusActive => 'Actif';

  @override
  String get vehicleStatusSuspended => 'Suspendu';

  @override
  String get vehicleStatusRetired => 'Retiré';

  @override
  String get vehiclePlateLabel => 'Immatriculation';

  @override
  String get availabilityTitle => 'Disponibilité';

  @override
  String get availabilityStatusOffline => 'Hors ligne';

  @override
  String get availabilityStatusAvailable => 'Disponible';

  @override
  String get availabilityStatusBusy => 'Occupé';

  @override
  String get availabilityUpdating => 'Mise à jour…';

  @override
  String get availabilityUpdateFailed =>
      'Impossible de mettre à jour votre disponibilité';

  @override
  String availabilityActiveMissions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livraisons en cours',
      one: '1 livraison en cours',
      zero: 'Aucune livraison en cours',
    );
    return '$_temp0';
  }

  @override
  String availabilityActiveRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count courses en cours',
      one: '1 course en cours',
      zero: 'Aucune course en cours',
    );
    return '$_temp0';
  }

  @override
  String availabilityPendingOffers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offres de course en attente',
      one: '1 offre de course en attente',
      zero: 'Aucune offre de course en attente',
    );
    return '$_temp0';
  }

  @override
  String get workFeedTitle => 'Fil de travail';

  @override
  String get workFeedEmpty => 'Rien d\'assigné pour le moment';

  @override
  String get workFeedEmptyBody =>
      'Les nouvelles missions de livraison et courses assignées apparaîtront ici.';

  @override
  String get workFeedTypeDelivery => 'Livraison';

  @override
  String get workFeedTypeRide => 'Course';

  @override
  String get workFeedFilterAll => 'Tout';

  @override
  String get workFeedFilterDelivery => 'Livraison';

  @override
  String get workFeedFilterRides => 'Courses';

  @override
  String get workFeedFilterActive => 'En cours';

  @override
  String get workFeedFilterPending => 'En attente';

  @override
  String deliveryCodBadge(String amount) {
    return 'Encaissement : $amount';
  }

  @override
  String get financeAmountToCollectLabel => 'À encaisser';

  @override
  String get financeAmountToCollectHint =>
      'Encaissez ce montant auprès du client avant de terminer la livraison.';

  @override
  String get financeCodSafetyNotice =>
      'Cette somme appartient à NOKI jusqu\'à sa réconciliation. Elle ne correspond pas à vos gains.';

  @override
  String get financeEstimatedFareLabel => 'Tarif estimé';

  @override
  String get financeEstimatedFareHint =>
      'Affiché comme contexte opérationnel de course, pas comme gain chauffeur validé.';

  @override
  String get missionDetailTitle => 'Mission';

  @override
  String get missionSectionPickup => 'Enlèvement';

  @override
  String get missionSectionDropoff => 'Livraison';

  @override
  String get missionSectionFinancial => 'Finances';

  @override
  String get missionSectionMission => 'Mission';

  @override
  String get missionSectionEvidence => 'Vérification de remise';

  @override
  String get missionSectionIncidents => 'Incidents';

  @override
  String get missionSectionNotAvailable => 'Non disponible pour cette mission';

  @override
  String get missionCallAction => 'Appeler';

  @override
  String get missionNavigateAction => 'Itinéraire';

  @override
  String get missionFinancialCodLabel => 'Paiement à la livraison';

  @override
  String get missionFinancialNoCurrency =>
      'Devise non disponible pour ce montant';

  @override
  String missionLineItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count articles',
      one: '1 article',
      zero: 'Aucun article',
    );
    return '$_temp0';
  }

  @override
  String get missionTimestampAssigned => 'Assignée';

  @override
  String get missionTimestampOutForDelivery => 'En cours de livraison';

  @override
  String get missionTimestampDelivered => 'Livrée';

  @override
  String get missionTimestampFailed => 'Échouée';

  @override
  String get missionStatusReadyForDispatch => 'Prête à expédier';

  @override
  String get missionStatusAssigned => 'Assignée';

  @override
  String get missionStatusOutForDelivery => 'En cours de livraison';

  @override
  String get missionStatusDelivered => 'Livrée';

  @override
  String get missionStatusFailed => 'Échouée';

  @override
  String get missionStatusCancelled => 'Annulée';

  @override
  String get missionOtpRequestCta => 'Demander le code de remise';

  @override
  String get missionOtpRequestAgainCta => 'Demander un nouveau code';

  @override
  String missionOtpChallengeStatus(String status) {
    return 'Statut du code : $status';
  }

  @override
  String get missionOtpCodeLabel => 'Code à 6 chiffres';

  @override
  String get missionOtpVerifyCta => 'Vérifier le code';

  @override
  String get missionOtpVerifiedLabel => 'Code de remise vérifié';

  @override
  String get otpStatusPending => 'En attente';

  @override
  String get otpStatusVerified => 'Vérifié';

  @override
  String get otpStatusExpired => 'Expiré';

  @override
  String get otpStatusLocked => 'Bloqué';

  @override
  String get otpStatusRevoked => 'Révoqué';

  @override
  String get missionCompleteCta => 'Terminer la mission';

  @override
  String get missionCompleteRequiresOtp =>
      'Vérifiez le code de remise avant de terminer';

  @override
  String get missionCompleteRequiresOutForDelivery =>
      'Cette mission peut être terminée une fois en cours de livraison';

  @override
  String get missionAlreadyCompleted => 'Cette mission a déjà été terminée';

  @override
  String get incidentTypeLabel => 'Type d\'incident';

  @override
  String get incidentTypeDelay => 'Retard';

  @override
  String get incidentTypeVehicleIssue => 'Problème véhicule';

  @override
  String get incidentTypeSafety => 'Sécurité';

  @override
  String get incidentTypeOther => 'Autre';

  @override
  String get incidentStatusOpen => 'Ouvert';

  @override
  String get incidentStatusResolved => 'Résolu';

  @override
  String get incidentCommentLabel => 'Commentaire (facultatif)';

  @override
  String get incidentSubmitCta => 'Signaler un incident';

  @override
  String get incidentsEmpty => 'Aucun incident signalé';

  @override
  String get qrEntryTitle => 'Saisir le QR code';

  @override
  String get qrEntryHint =>
      'Saisissez le jeton du QR code de remise manuellement.';

  @override
  String get qrEntryTokenLabel => 'Jeton QR';

  @override
  String get qrEntrySubmitCta => 'Valider';

  @override
  String get qrEntryUseCameraCta => 'Scanner avec la caméra';

  @override
  String get qrScanTitle => 'Scanner le QR code';

  @override
  String get qrScanHint =>
      'Pointez votre caméra vers le QR code de la livraison.';

  @override
  String get qrScanManualEntryCta => 'Saisir le code manuellement';

  @override
  String get qrScanPermissionDenied =>
      'L\'accès à la caméra a été refusé. Saisissez le code manuellement.';

  @override
  String get qrScanCameraUnavailable =>
      'La lecture par caméra n\'est pas disponible sur cet appareil. Saisissez le code manuellement.';

  @override
  String get serviceTypeTaxi => 'Taxi';

  @override
  String get serviceTypeTaxiMoto => 'Taxi Moto';

  @override
  String get serviceTypeCourier => 'Coursier';

  @override
  String get serviceTypeCargo => 'Cargo';

  @override
  String get vehicleClassVan => 'Camionnette';

  @override
  String get vehicleClassTruckSmall => 'Petit camion';

  @override
  String get vehicleClassTruckMedium => 'Camion moyen';

  @override
  String get vehicleClassTruckLarge => 'Grand camion';

  @override
  String get mobilityCargoSectionTitle => 'Cargo';

  @override
  String get mobilityCargoVehicleRequiredLabel => 'Véhicule requis';

  @override
  String get mobilityCargoWeightLabel => 'Poids';

  @override
  String get mobilityCargoQuantityLabel => 'Quantité';

  @override
  String get mobilityCargoDimensionsLabel => 'Dimensions';

  @override
  String get mobilityCargoFragileLabel => 'Fragile';

  @override
  String get mobilityCargoDescriptionLabel => 'Description';

  @override
  String get mobilityOfferLabel => 'Offre';

  @override
  String get mobilityRideLabel => 'Course en cours';

  @override
  String get mobilityOfferDetailTitle => 'Offre de course';

  @override
  String get mobilityOfferNoLongerAvailable =>
      'Cette offre n\'est plus disponible';

  @override
  String get mobilityEstimatedFareLabel => 'Tarif estimé';

  @override
  String get mobilityAcceptOfferCta => 'Accepter l\'offre';

  @override
  String get mobilityOfferExpiresInLabel => 'Expire dans';

  @override
  String get mobilityOfferExpiredLabel => 'Offre expirée';

  @override
  String get mobilityDriverNetLabel => 'Votre gain';

  @override
  String get mobilityCommissionLabel => 'Commission NOKI';

  @override
  String get mobilityDistanceToPickupLabel => 'Distance jusqu\'au client';

  @override
  String get mobilityTripDistanceLabel => 'Distance du trajet';

  @override
  String get mobilityEtaLabel => 'Durée estimée';

  @override
  String get mobilityPaymentMethodLabel => 'Mode de paiement';

  @override
  String get mobilityPaymentMethodCash => 'Espèces';

  @override
  String get mobilityPaymentMethodMobileMoney => 'Mobile Money';

  @override
  String get mobilityRefuseOfferCta => 'Refuser';

  @override
  String get mobilityOfferDeclineConfirmTitle => 'Refuser cette course ?';

  @override
  String get mobilityOfferDeclineConfirmBody =>
      'Vous ne serez jamais pénalisé pour avoir refusé une course dangereuse ou inadaptée.';

  @override
  String get mobilityOfferDeclineConfirmCta => 'Oui, refuser';

  @override
  String get mobilityRideDetailTitle => 'Course';

  @override
  String get mobilityFareLabel => 'Tarif';

  @override
  String get mobilityTimelineTitle => 'Chronologie';

  @override
  String get mobilityRideNoActionsAvailable =>
      'Aucune action disponible pour cette course pour le moment';

  @override
  String get rideStatusDriverAssigned => 'Assignée';

  @override
  String get rideStatusDriverEnRoute => 'Chauffeur en route';

  @override
  String get rideStatusDriverArrived => 'Chauffeur arrivé';

  @override
  String get rideStatusInProgress => 'En cours';

  @override
  String get rideStatusCompleted => 'Terminée';

  @override
  String get rideStatusCancelled => 'Annulée';

  @override
  String get rideActionMarkEnRoute => 'Se mettre en route';

  @override
  String get rideActionMarkArrived => 'Signaler l\'arrivée';

  @override
  String get rideActionStart => 'Démarrer la course';

  @override
  String get rideActionComplete => 'Terminer la course';

  @override
  String get rideActionCancel => 'Annuler la course';

  @override
  String get mobilityIncidentTypeRide => 'Course';

  @override
  String get mobilityIncidentTypeDriver => 'Chauffeur';

  @override
  String get mobilityIncidentTypeCustomerComplaint => 'Réclamation client';

  @override
  String get mobilityIncidentStatusInProgress => 'En cours';

  @override
  String get mobilityIncidentStatusDismissed => 'Rejeté';

  @override
  String get settingsTitle => 'Profil';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsTheme => 'Apparence';

  @override
  String get settingsThemeSystem => 'Système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsLogout => 'Se déconnecter';

  @override
  String get settingsLogoutConfirmTitle => 'Se déconnecter ?';

  @override
  String get settingsLogoutConfirmBody =>
      'Vous devrez vous reconnecter pour accéder à votre travail.';

  @override
  String get settingsCancel => 'Annuler';

  @override
  String get settingsAlertsTitle => 'Alertes de course';

  @override
  String get settingsVibrationToggle => 'Vibration pour une nouvelle course';

  @override
  String get settingsVoiceToggle => 'Annonce vocale pour une nouvelle course';

  @override
  String get profileIdentityEyebrow => 'Identité chauffeur';

  @override
  String get profileNoEmail => 'Aucun e-mail de contact disponible';

  @override
  String get profileOperationalTitle => 'Statut opérationnel';

  @override
  String get profileOrganizationTitle => 'Organisation';

  @override
  String get profileOrganizationLabel => 'Organisation';

  @override
  String get profileVehicleTitle => 'Véhicule et services';

  @override
  String get profileActivationTitle => 'Activation et documents';

  @override
  String get profileDocumentsBackendRequired =>
      'Les documents chauffeur et contrôles de conformité nécessitent un support backend.';

  @override
  String get profileActivityTitle => 'Activité opérationnelle';

  @override
  String get profileActivityBody =>
      'Les livraisons terminées et les courses Mobility sont toutes deux disponibles aujourd\'hui.';

  @override
  String get profileNotificationsBackendRequired =>
      'Un centre de notifications dédié nécessite un support backend.';

  @override
  String get profilePreferencesTitle => 'Préférences';

  @override
  String get profileOpenVehicles => 'Ouvrir les véhicules';

  @override
  String get profileOpenHistory => 'Ouvrir l\'historique des livraisons';

  @override
  String get profileOpenMobilityHistory => 'Ouvrir l\'historique Mobility';

  @override
  String get mobilityHistoryTitle => 'Historique Mobility';

  @override
  String get mobilityHistoryEmpty => 'Aucune course Mobility terminée';

  @override
  String get profileVehicleUnavailable =>
      'Aucun véhicule assigné pour le moment';

  @override
  String get profileStatusDelivery => 'Livraison';

  @override
  String get profileStatusMobility => 'Mobilité';

  @override
  String get profileStatusAvailability => 'Disponibilité';

  @override
  String get profileStatusOnboarding => 'Activation';

  @override
  String get profileStatusActive => 'Actif';

  @override
  String get profileStatusInactive => 'Inactif';

  @override
  String get profileStatusSuspended => 'Suspendu';

  @override
  String get profileStatusOffline => 'Hors ligne';

  @override
  String get profileStatusAvailable => 'Disponible';

  @override
  String get profileStatusBusy => 'Occupé';

  @override
  String get profileStatusDraft => 'Brouillon';

  @override
  String get profileStatusSubmitted => 'Soumis';

  @override
  String get profileStatusUnderReview => 'En revue';

  @override
  String get profileStatusApproved => 'Approuvé';

  @override
  String get profileStatusRejected => 'Rejeté';

  @override
  String get accessDeniedTitle =>
      'Ce compte ne peut pas utiliser NOKI Chauffeur';

  @override
  String get accessDeniedBody =>
      'Votre compte n\'est enregistré comme chauffeur dans aucune organisation. Contactez votre organisation si vous pensez qu\'il s\'agit d\'une erreur.';

  @override
  String get accessDeniedSignOut => 'Se déconnecter';

  @override
  String get errorNetwork =>
      'Pas de connexion. Vérifiez votre connexion internet et réessayez.';

  @override
  String get errorTimeout =>
      'Le serveur a mis trop de temps à répondre. Réessayez.';

  @override
  String get errorUnauthenticated =>
      'Votre session a expiré. Reconnectez-vous.';

  @override
  String get errorForbidden => 'Vous n\'avez pas accès à cette ressource.';

  @override
  String get errorNotFound => 'Introuvable.';

  @override
  String get errorValidation => 'Certaines informations ne sont pas valides.';

  @override
  String get errorConflict =>
      'Cette action n\'a pas pu être effectuée en raison d\'un conflit.';

  @override
  String get errorRateLimited =>
      'Trop de tentatives. Patientez un instant puis réessayez.';

  @override
  String errorRateLimitedWithSeconds(int seconds) {
    return 'Trop de tentatives. Réessayez dans ${seconds}s.';
  }

  @override
  String get errorServer =>
      'Une erreur est survenue de notre côté. Réessayez sous peu.';

  @override
  String get errorUnknown => 'Une erreur est survenue.';

  @override
  String get errorMfaCodeInvalid => 'Ce code n\'est pas valide. Réessayez.';

  @override
  String get errorMfaChallengeExpired =>
      'Cette étape de connexion a expiré. Reconnectez-vous.';

  @override
  String get errorMfaLocked =>
      'Trop de codes incorrects. Patientez quelques minutes puis réessayez.';

  @override
  String get errorInvalidCredentials =>
      'Identifiant ou mot de passe incorrect.';

  @override
  String get errorSessionExpired => 'Votre session a expiré. Reconnectez-vous.';

  @override
  String get actionRetry => 'Réessayer';

  @override
  String get offlineBannerMessage =>
      'Vous êtes hors ligne. Certaines informations peuvent ne pas être à jour.';

  @override
  String get missionMapTitle => 'Carte';

  @override
  String get missionMapBackToDetails => 'Détails';

  @override
  String get missionMapNextActionOtp =>
      'Demandez le code de remise pour terminer cette livraison';

  @override
  String get mobilityMapTitle => 'Carte';

  @override
  String get homeContinueDelivery => 'Continuer la livraison en cours';

  @override
  String get homeContinueRide => 'Continuer la course en cours';

  @override
  String get homeTrackingIdle => 'Pas de suivi - hors ligne';

  @override
  String get homeTrackingPermissionNeeded =>
      'Autorisation de localisation requise pour le suivi';

  @override
  String get deliveryHistoryTitle => 'Historique des livraisons';

  @override
  String get deliveryHistoryEmpty => 'Aucune livraison terminée pour le moment';

  @override
  String get locationPermissionRationale =>
      'NOKI Chauffeur a besoin de votre position pour l\'afficher sur la carte pendant une livraison ou une course en cours.';

  @override
  String get locationGrantAction => 'Autoriser la localisation';

  @override
  String get locationDeniedForever =>
      'L\'accès à la position a été définitivement refusé. Activez-le dans les Réglages pour utiliser la carte.';

  @override
  String get locationServiceDisabled =>
      'Les services de localisation sont désactivés sur cet appareil. Activez-les pour utiliser la carte.';

  @override
  String get locationOpenSettings => 'Ouvrir les réglages';

  @override
  String get locationErrorGeneric =>
      'Impossible de lire l\'état de l\'autorisation de localisation.';

  @override
  String get mapGpsLive => 'GPS actif';

  @override
  String get mapGpsLocating => 'Localisation en cours';

  @override
  String get mapGpsUnavailable => 'Position indisponible';

  @override
  String get mapGpsDisabled => 'GPS désactivé';

  @override
  String get mapRecenterAction => 'Recentrer';

  @override
  String get mapNotConfigured =>
      'Carte non configurée pour cette version de l\'application';

  @override
  String get navigationRouteUnavailable =>
      'Itinéraire indisponible pour le moment.';

  @override
  String get navigationRetryAction => 'Réessayer';

  @override
  String navigationEtaLabel(String time) {
    return 'Arrivée estimée à $time';
  }

  @override
  String navigationDistanceRemainingLabel(String distance) {
    return '$distance restants';
  }

  @override
  String navigationNextManeuverLabel(String distance, String instruction) {
    return 'Dans $distance : $instruction';
  }

  @override
  String homeMapServiceZone(String zone) {
    return 'Zone de service : $zone';
  }

  @override
  String get homeMapPositionLive => 'Position GPS en direct';

  @override
  String get homeMapWaitingGps => 'En attente du signal GPS';

  @override
  String get locationOpenLocationSettings => 'Activer le GPS';

  @override
  String get profileStatusNotEnabled => 'Non activé';

  @override
  String get profileStatusUnavailable => 'Indisponible';

  @override
  String get workFeedFilterTaxi => 'Taxi';

  @override
  String get workFeedFilterTaxiMoto => 'Taxi Moto';

  @override
  String get workFeedFilterParcel => 'Colis';

  @override
  String get workFeedFilterCargo => 'Cargo';

  @override
  String get workFeedFilterEmptyTitle => 'Aucun résultat pour ce filtre';

  @override
  String get workFeedFilterReset => 'Tout afficher';

  @override
  String get workFeedAccessUnavailableTitle => 'Fil de travail indisponible';

  @override
  String get workFeedAccessUnavailableBody =>
      'Votre compte n\'a pas accès à ce fil de travail dans cette organisation.';

  @override
  String get deliveryHistoryUnavailableTitle =>
      'Historique des livraisons indisponible';

  @override
  String get deliveryHistoryUnavailableBody =>
      'Le service Livraison n\'est pas activé sur votre profil chauffeur pour cette organisation.';

  @override
  String get mobilityHistoryUnavailableTitle =>
      'Historique Mobility indisponible';

  @override
  String get mobilityHistoryUnavailableBody =>
      'L\'historique des courses Mobility n\'est pas encore disponible pour votre compte sur ce serveur.';

  @override
  String get navEarnings => 'Gains';

  @override
  String get navGoals => 'Objectifs';

  @override
  String get goalsTitle => 'Objectifs et progression';

  @override
  String get goalsLevelSectionTitle => 'Niveau';

  @override
  String get goalsMaxLevelReached => 'Niveau maximum atteint';

  @override
  String goalsRidesToNextLevelLabel(String count) {
    return '$count courses jusqu\'au niveau suivant';
  }

  @override
  String get goalsDailyGoalLabel => 'Objectif du jour';

  @override
  String get goalsWeeklyGoalLabel => 'Objectif de la semaine';

  @override
  String get goalsEarningsProgressLabel => 'Gains';

  @override
  String get goalsRidesProgressLabel => 'Courses';

  @override
  String get goalsNoGoalConfigured =>
      'Aucun objectif configuré pour le moment.';

  @override
  String get goalsBadgesSectionTitle => 'Badges et accomplissements';

  @override
  String get goalsNoBadgesYet =>
      'Aucun badge obtenu pour le moment. Continuez à offrir un service de qualité !';

  @override
  String get badgePunctuality => 'Ponctualité';

  @override
  String get badgeSatisfaction => 'Satisfaction client';

  @override
  String get badgeResponsibleDriving => 'Conduite responsable';

  @override
  String get badgeReliability => 'Fiabilité';

  @override
  String get levelNewDriver => 'Nouveau chauffeur';

  @override
  String get levelBronze => 'Bronze';

  @override
  String get levelSilver => 'Argent';

  @override
  String get levelGold => 'Or';

  @override
  String get levelPlatinum => 'Platine';

  @override
  String get levelChampion => 'Champion NOKI';

  @override
  String get homeCockpitEarningsTodayLabel => 'Gains du jour';

  @override
  String get homeCockpitRidesTodayLabel => 'Courses terminées';

  @override
  String get homeCockpitBalanceLabel => 'Solde disponible';

  @override
  String get homeCockpitLastRideLabel => 'Dernière course';

  @override
  String get homeCockpitNoRideYetLabel => 'Aucune course encore';

  @override
  String get earningsTodayLabel => 'Aujourd\'hui';

  @override
  String get earningsWeekLabel => 'Cette semaine';

  @override
  String get earningsMonthLabel => 'Ce mois';

  @override
  String get earningsTitle => 'Gains et portefeuille';

  @override
  String get earningsAvailableLabel => 'Disponible';

  @override
  String get earningsPendingLabel => 'En attente';

  @override
  String get earningsPaidLabel => 'Payé';

  @override
  String get earningsOnHoldLabel => 'Bloqué';

  @override
  String get earningsZeroHint => 'Votre solde vérifié est actuellement à 0.';

  @override
  String get earningsUnavailableTitle => 'Portefeuille indisponible';

  @override
  String get earningsUnavailableBody =>
      'Les données de gains et de portefeuille chauffeur ne sont pas encore disponibles sur ce serveur.';

  @override
  String earningsRulesMissingNotice(String services) {
    return 'Règle de rémunération en attente d\'approbation pour : $services';
  }

  @override
  String get earningsTabMissions => 'Gains par mission';

  @override
  String get earningsTabPayouts => 'Paiements';

  @override
  String get earningsTabCod => 'COD';

  @override
  String get earningsEmptyMissionsTitle => 'Aucun gain enregistré';

  @override
  String get earningsEmptyMissionsBody =>
      'Vos gains validés par mission et par course apparaîtront ici en XAF.';

  @override
  String get earningsEmptyPayoutsTitle => 'Aucune demande de paiement';

  @override
  String get earningsEmptyPayoutsBody =>
      'Vos demandes et versements apparaîtront ici avec leur statut.';

  @override
  String get earningsEmptyCodTitle => 'Aucun encaissement COD';

  @override
  String get earningsEmptyCodBody =>
      'Les montants espèces encaissés pour NOKI apparaîtront séparément ici.';

  @override
  String get earningsCodSectionTitle => 'Encaissements COD (séparés des gains)';

  @override
  String get earningsCodToRemitLabel => 'À reverser';

  @override
  String get earningsCodRemittedLabel => 'Reversé';

  @override
  String get earningsCodReconciledLabel => 'Rapproché';

  @override
  String get earningsCodSeparationNotice =>
      'Les espèces COD encaissées pour NOKI sont suivies séparément et ne s\'ajoutent pas à votre solde de gains.';

  @override
  String get earningsRequestPayoutButton => 'Demander un paiement';

  @override
  String get earningsPayoutSheetTitle => 'Demander un paiement';

  @override
  String get earningsPayoutEligibleAmount => 'Montant éligible';

  @override
  String get earningsPayoutDestinationLabel => 'Compte de versement';

  @override
  String get earningsPayoutNoMethod =>
      'Aucun moyen de paiement actif configuré';

  @override
  String get earningsPayoutConfirmButton => 'Confirmer la demande';

  @override
  String get earningsPayoutSuccessMessage =>
      'Demande de paiement envoyée pour validation Finance.';

  @override
  String get earningsPayoutCancelButton => 'Annuler la demande';

  @override
  String get earningsPayoutCancelledMessage =>
      'Demande de paiement annulée. Le montant redevient disponible.';

  @override
  String get earningsPayoutStatusPending => 'En attente de validation';

  @override
  String get earningsPayoutStatusApproved => 'Approuvé';

  @override
  String get earningsPayoutStatusSent => 'Envoyé';

  @override
  String get earningsPayoutStatusPaid => 'Payé';

  @override
  String get earningsPayoutStatusOnHold => 'Bloqué';

  @override
  String get earningsPayoutStatusFailed => 'Échoué';

  @override
  String get earningsPayoutStatusCancelled => 'Annulé';

  @override
  String get earningsObligationStatusOpen => 'Disponible';

  @override
  String get earningsObligationStatusAllocated => 'Alloué au paiement';

  @override
  String get earningsObligationStatusSettled => 'Payé';

  @override
  String get earningsObligationStatusOnHold => 'Bloqué';

  @override
  String get earningsObligationReceivableTag => 'Commission espèces';

  @override
  String get earningsCodStatusDeclared => 'À reverser';

  @override
  String get earningsCodStatusRemitted => 'Reversé';

  @override
  String get earningsCodStatusReconciled => 'Rapproché';

  @override
  String get earningsCodStatusVoided => 'Annulé';

  @override
  String earningsMissionRefLabel(String ref) {
    return 'Référence : $ref';
  }

  @override
  String get profileSettingsSectionTitle => 'Réglages';

  @override
  String get profileAppearanceLabel => 'Apparence';

  @override
  String get profileAuthorizedServicesLabel => 'Services autorisés';

  @override
  String get profileAvatarSheetTitle => 'Photo de profil';

  @override
  String get profileAvatarChooseGallery => 'Choisir depuis la galerie';

  @override
  String get profileAvatarChooseCamera => 'Prendre une photo';

  @override
  String get profileAvatarReplace => 'Remplacer la photo';

  @override
  String get profileAvatarRemove => 'Retirer la photo';

  @override
  String get profileAvatarSave => 'Enregistrer';

  @override
  String get profileAvatarSavedMessage => 'Photo de profil enregistrée.';

  @override
  String get profileAvatarRemovedMessage => 'Photo de profil retirée.';

  @override
  String get profileAvatarUnavailableMessage =>
      'La gestion de la photo de profil n\'est pas encore disponible sur ce serveur.';

  @override
  String get profileAvatarEditTooltip => 'Modifier la photo de profil';

  @override
  String get settingsPhoneVerificationTitle =>
      'Vérifier le numéro de téléphone';

  @override
  String get settingsPhoneVerificationSubtitle =>
      'Activer la connexion avec votre numéro de téléphone';

  @override
  String get phoneVerificationHeadline => 'Vérifier le numéro de téléphone';

  @override
  String get phoneVerificationEnterPhoneSubheadline =>
      'Nous allons envoyer un code à 6 chiffres pour confirmer que ce numéro est bien le vôtre.';

  @override
  String get phoneVerificationSendCode => 'Envoyer le code';

  @override
  String get phoneVerificationCodeSentMessage =>
      'Saisissez le code à 6 chiffres que nous venons de vous envoyer.';

  @override
  String get phoneVerificationCodeLabel => 'Code de vérification';

  @override
  String get phoneVerificationCodeRequired => 'Saisissez le code à 6 chiffres.';

  @override
  String get phoneVerificationVerify => 'Vérifier';

  @override
  String get phoneVerificationResend => 'Renvoyer le code';

  @override
  String get phoneVerificationChangeNumber => 'Changer de numéro';

  @override
  String get phoneVerificationCodeInvalid =>
      'Ce code n\'est pas valide. Réessayez.';

  @override
  String get phoneVerificationCodeExpired =>
      'Ce code a expiré. Demandez-en un nouveau.';

  @override
  String get phoneVerificationAlreadyOwned =>
      'Ce numéro de téléphone est déjà associé à un autre compte.';

  @override
  String get phoneVerificationChangeNotSupported =>
      'Votre numéro est déjà vérifié et ne peut pas encore être modifié.';

  @override
  String get phoneVerificationSuccessMessage =>
      'Votre numéro de téléphone est vérifié. Vous pouvez maintenant vous connecter avec.';

  @override
  String get phoneVerificationDone => 'Terminé';

  @override
  String get loginRestoreSession => 'Reprendre ma session';

  @override
  String get availabilityLiveBadge => 'DIRECT';

  @override
  String get availabilityNotApplicable =>
      'Aucun statut Mobility à régler pour ce compte.';

  @override
  String get availabilityManagedDuringRide =>
      'Statut géré automatiquement pendant la course.';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get mobilityOfferDeclinedMessage => 'Proposition refusée.';

  @override
  String get rideCancelConfirmTitle => 'Annuler la course ?';

  @override
  String get rideCancelConfirmBody =>
      'Cette course est déjà acceptée. L’annulation est définitive.';

  @override
  String get rideCancelKeepCta => 'Garder la course';

  @override
  String get profileAvatarAccessDenied =>
      'Accès à l’appareil photo ou aux photos refusé. Autorisez-le dans les réglages.';

  @override
  String get workFeedStatusOffer => 'Proposition';

  @override
  String get backgroundGpsNoticeTitle => 'NOKI Driver : suivi actif';

  @override
  String get backgroundGpsNoticeText =>
      'Votre position est partagée pendant la course ou la livraison en cours.';

  @override
  String get settingsBackgroundGpsTitle => 'Suivi en arrière-plan';

  @override
  String get settingsBackgroundGpsBody =>
      'Partager ma position quand l’application est en arrière-plan, uniquement pendant une course ou une livraison. Consomme davantage de batterie.';

  @override
  String get mapDriverMarker => 'Votre position';

  @override
  String get mapPickupMarker => 'Point de retrait';

  @override
  String get mapDestinationMarker => 'Destination';
}
