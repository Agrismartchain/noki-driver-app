import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/api/generated/driver_models.generated.dart';
import '../../core/errors/app_failure.dart';
import '../../core/errors/error_view.dart';
import '../../core/errors/failure_localizer.dart';
import '../../core/i18n/generated/app_localizations.dart';
import '../../core/location/live_position_provider.dart';
import '../../core/location/location_permission_state.dart';
import '../../core/location/location_repository.dart';
import '../../core/settings/offer_alert_settings_controller.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/ui/noki_ui.dart';
import '../../core/voice/voice_announcer.dart';
import '../driver_context/driver_context_repository.dart';
import '../work_feed/work_feed_repository.dart';
import 'cargo_summary_card.dart';
import 'mobility_repository.dart';
import 'mobility_ride_screen.dart';
import 'mobility_status_presentation.dart';

class MobilityOfferDetailViewModel {
  const MobilityOfferDetailViewModel({
    required this.id,
    required this.serviceType,
    required this.status,
    required this.pickupAddressSnapshot,
    required this.dropoffAddressSnapshot,
    required this.pickupLatitude,
    required this.pickupLongitude,
    required this.estimatedFare,
    required this.estimatedRoadDistanceKm,
    required this.estimatedDurationMinutes,
    required this.cargoSummary,
    required this.paymentMethod,
    required this.driverNetAmount,
    required this.platformCommissionAmount,
    required this.offeredAt,
    required this.expiresAt,
  });

  factory MobilityOfferDetailViewModel.fromOffer(DriverMobilityOfferDto offer) {
    return MobilityOfferDetailViewModel(
      id: offer.id,
      serviceType: offer.serviceType,
      status: offer.status,
      pickupAddressSnapshot: offer.pickupAddressSnapshot,
      dropoffAddressSnapshot: offer.dropoffAddressSnapshot,
      pickupLatitude: offer.pickupLatitude,
      pickupLongitude: offer.pickupLongitude,
      estimatedFare: offer.estimatedFare,
      estimatedRoadDistanceKm:
          offer.estimatedRoadDistanceKm ?? offer.geodesicDistanceKm,
      estimatedDurationMinutes: offer.estimatedDurationMinutes,
      cargoSummary: offer.cargoSummary,
      paymentMethod: offer.paymentMethod,
      driverNetAmount: offer.driverNetAmount,
      platformCommissionAmount: offer.platformCommissionAmount,
      offeredAt: DateTime.tryParse(offer.offeredAt),
      expiresAt: DateTime.tryParse(offer.expiresAt),
    );
  }

  /// The Work Feed card only carries a reduced shape -- no payment method, no
  /// commission preview, no real expiry -- so this fallback honestly omits
  /// what it does not have rather than inventing it.
  factory MobilityOfferDetailViewModel.fromWorkFeedItem(
    DriverWorkFeedItemDto item,
  ) {
    return MobilityOfferDetailViewModel(
      id: item.underlyingResource.resourceId,
      serviceType: _offerServiceTypeFromWorkFeed(item.serviceType),
      status: item.status,
      pickupAddressSnapshot:
          item.pickup?.addressLine1 ?? item.pickup?.label ?? '',
      dropoffAddressSnapshot:
          item.dropoff?.addressLine1 ?? item.dropoff?.label ?? '',
      pickupLatitude: item.pickup?.latitude,
      pickupLongitude: item.pickup?.longitude,
      estimatedFare: item.amount == null
          ? null
          : DriverWorkMoneySummaryDto(
              amount: item.amount!.amount,
              currencyCode: item.amount!.currencyCode,
            ),
      estimatedRoadDistanceKm: null,
      estimatedDurationMinutes: null,
      cargoSummary: item.cargoSummary,
      paymentMethod: null,
      driverNetAmount: null,
      platformCommissionAmount: null,
      offeredAt: null,
      expiresAt: null,
    );
  }

  final String id;
  final DriverMobilityOfferDtoServiceType serviceType;
  final String status;
  final String pickupAddressSnapshot;
  final String dropoffAddressSnapshot;
  final num? pickupLatitude;
  final num? pickupLongitude;
  final DriverWorkMoneySummaryDto? estimatedFare;
  final num? estimatedRoadDistanceKm;
  final num? estimatedDurationMinutes;
  final DriverCargoSummaryDto? cargoSummary;
  final DriverMobilityOfferDtoPaymentMethod? paymentMethod;
  final String? driverNetAmount;
  final String? platformCommissionAmount;
  final DateTime? offeredAt;
  final DateTime? expiresAt;
}

DriverMobilityOfferDtoServiceType _offerServiceTypeFromWorkFeed(
  DriverWorkFeedItemDtoServiceType type,
) {
  switch (type) {
    case DriverWorkFeedItemDtoServiceType.taxiMoto:
      return DriverMobilityOfferDtoServiceType.taxiMoto;
    case DriverWorkFeedItemDtoServiceType.courier:
      return DriverMobilityOfferDtoServiceType.courier;
    case DriverWorkFeedItemDtoServiceType.cargo:
      return DriverMobilityOfferDtoServiceType.cargo;
    case DriverWorkFeedItemDtoServiceType.delivery:
    case DriverWorkFeedItemDtoServiceType.taxi:
    case DriverWorkFeedItemDtoServiceType.unknown:
      return DriverMobilityOfferDtoServiceType.taxi;
  }
}

IconData _offerServiceTypeIcon(DriverMobilityOfferDtoServiceType type) {
  switch (type) {
    case DriverMobilityOfferDtoServiceType.taxiMoto:
      return Icons.moped_outlined;
    case DriverMobilityOfferDtoServiceType.cargo:
      return Icons.local_shipping_outlined;
    case DriverMobilityOfferDtoServiceType.courier:
      return Icons.inventory_2_outlined;
    case DriverMobilityOfferDtoServiceType.taxi:
    case DriverMobilityOfferDtoServiceType.unknown:
      return Icons.local_taxi_outlined;
  }
}

/// Resolves an offer id (all the Work Feed card has -
/// `underlyingResource.resourceId`) against the real offers list - there is
/// no GET-by-id-offer endpoint, so this is the only honest way to reach an
/// offer's detail from the feed. If the offer is no longer in the list
/// (expired/superseded/accepted elsewhere between the feed load and the
/// tap), this shows a real empty state instead of a stale or fabricated one.
class MobilityOfferLookupScreen extends ConsumerWidget {
  const MobilityOfferLookupScreen({
    super.key,
    required this.offerId,
    required this.scope,
  });

  final String offerId;
  final DriverScope scope;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final asyncOffers = ref.watch(mobilityOffersProvider(scope));

    return asyncOffers.when(
      loading: () => Scaffold(
        appBar: AppBar(title: Text(l10n.mobilityOfferDetailTitle)),
        body: const LoadingView(),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(title: Text(l10n.mobilityOfferDetailTitle)),
        body: ErrorView(
          failure: error is AppFailure
              ? error
              : const AppFailure(AppFailureType.unknown),
          onRetry: () => ref.invalidate(mobilityOffersProvider(scope)),
        ),
      ),
      data: (list) {
        DriverMobilityOfferDto? offer;
        for (final candidate in list.items) {
          if (candidate.id == offerId) {
            offer = candidate;
            break;
          }
        }
        if (offer == null) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.mobilityOfferDetailTitle)),
            body: EmptyView(
              icon: Icons.local_taxi_outlined,
              title: l10n.mobilityOfferNoLongerAvailable,
            ),
          );
        }
        return MobilityOfferDetailScreen(offer: offer, scope: scope);
      },
    );
  }
}

/// Offer detail + Accept/Refuse, backed directly by the `DriverMobilityOfferDto`
/// the caller already has from the offers list - there is no
/// GET-by-id-offer endpoint to refresh from, so this screen does not read a
/// provider for the offer itself (only the mutations are state-managed).
///
/// Gamification mission (2026-12-01): the countdown mirrors the real backend
/// `expiresAt` (never a fake urgency timer), a sound + configurable vibration
/// fire once when the offer first renders, and refusing is a first-class,
/// never-penalized action -- exactly as available and as prominent as accepting.
class MobilityOfferDetailScreen extends ConsumerStatefulWidget {
  MobilityOfferDetailScreen({
    super.key,
    required DriverMobilityOfferDto offer,
    required this.scope,
  }) : offer = MobilityOfferDetailViewModel.fromOffer(offer);

  MobilityOfferDetailScreen.fromWorkFeedItem({
    super.key,
    required DriverWorkFeedItemDto item,
    required this.scope,
  }) : offer = MobilityOfferDetailViewModel.fromWorkFeedItem(item);

  final MobilityOfferDetailViewModel offer;
  final DriverScope scope;

  @override
  ConsumerState<MobilityOfferDetailScreen> createState() =>
      _MobilityOfferDetailScreenState();
}

class _MobilityOfferDetailScreenState
    extends ConsumerState<MobilityOfferDetailScreen> {
  bool _accepting = false;
  bool _declining = false;
  AppFailure? _failure;
  Timer? _ticker;
  DateTime? _expiresAt;

  @override
  void initState() {
    super.initState();
    // Only repaints while there is a real, unexpired deadline to count down.
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final expiresAt = _expiresAt;
      if (expiresAt == null) return;
      setState(() {});
      if (expiresAt.isBefore(DateTime.now().toUtc())) _ticker?.cancel();
    });
    // Fires once per screen open -- never repeats while the offer stays
    // visible, so it is an alert, not an alarm.
    WidgetsBinding.instance.addPostFrameCallback((_) => _alertOnce());
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _alertOnce() async {
    unawaited(SystemSound.play(SystemSoundType.alert));
    if (ref.read(offerVibrationEnabledProvider)) {
      unawaited(HapticFeedback.heavyImpact());
    }
    final l10n = AppLocalizations.of(context);
    final fare = widget.offer.estimatedFare;
    final spoken = fare == null
        ? offerServiceTypeLabel(l10n, widget.offer.serviceType)
        : '${offerServiceTypeLabel(l10n, widget.offer.serviceType)}. ${fare.amount} ${fare.currencyCode}.';
    unawaited(ref.read(voiceAnnouncerProvider).speak(spoken));
  }

  Future<void> _accept() async {
    if (_accepting || _declining) return;
    setState(() {
      _accepting = true;
      _failure = null;
    });
    try {
      final ride = await ref
          .read(mobilityRepositoryProvider)
          .acceptOffer(widget.offer.id);
      ref.invalidate(mobilityOffersProvider(widget.scope));
      ref.invalidate(currentRideProvider(widget.scope));
      ref.invalidate(workFeedProvider(widget.scope));
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) =>
              MobilityRideScreen(rideId: ride.id, scope: widget.scope),
        ),
      );
    } on AppFailure catch (failure) {
      _refreshAfterRejection(failure);
      if (mounted) setState(() => _failure = failure);
    } finally {
      if (mounted) setState(() => _accepting = false);
    }
  }

  /// The offer expired or was taken: the lists must stop showing it.
  void _refreshAfterRejection(AppFailure failure) {
    if (!mounted) return;
    if (failure.type != AppFailureType.conflict &&
        failure.type != AppFailureType.notFound) {
      return;
    }
    ref.invalidate(mobilityOffersProvider(widget.scope));
    ref.invalidate(workFeedProvider(widget.scope));
  }

  Future<void> _confirmAndDecline() async {
    if (_accepting || _declining) return;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.mobilityOfferDeclineConfirmTitle),
        content: Text(l10n.mobilityOfferDeclineConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.settingsCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.mobilityOfferDeclineConfirmCta),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() {
      _declining = true;
      _failure = null;
    });
    try {
      await ref.read(mobilityRepositoryProvider).declineOffer(widget.offer.id);
      ref.invalidate(mobilityOffersProvider(widget.scope));
      ref.invalidate(workFeedProvider(widget.scope));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.mobilityOfferDeclinedMessage)),
      );
      Navigator.of(context).pop();
    } on AppFailure catch (failure) {
      _refreshAfterRejection(failure);
      if (mounted) setState(() => _failure = failure);
    } finally {
      if (mounted) setState(() => _declining = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.nokiColors;
    // A work-feed card carries no expiry, payment method or net amount: take
    // them from the offers list when the same offer is there.
    var offer = widget.offer;
    final listed = ref
        .watch(mobilityOffersProvider(widget.scope))
        .valueOrNull
        ?.items
        .where((candidate) => candidate.id == offer.id);
    if (listed != null && listed.isNotEmpty) {
      offer = MobilityOfferDetailViewModel.fromOffer(listed.first);
    }
    // Kept once known, so an offer dropping out of the list on expiry does
    // not silently re-enable the buttons.
    _expiresAt = offer.expiresAt ?? _expiresAt;
    final remaining = _expiresAt?.difference(DateTime.now().toUtc());
    final expired = remaining?.isNegative ?? false;

    final asyncPermission = ref.watch(locationPermissionStateProvider);
    final isGranted =
        asyncPermission.valueOrNull == LocationPermissionState.granted;
    final asyncPosition = isGranted ? ref.watch(livePositionProvider) : null;
    final position = asyncPosition?.valueOrNull;
    final distanceToPickupKm =
        position != null &&
            offer.pickupLatitude != null &&
            offer.pickupLongitude != null
        ? Geolocator.distanceBetween(
                position.latitude,
                position.longitude,
                offer.pickupLatitude!.toDouble(),
                offer.pickupLongitude!.toDouble(),
              ) /
              1000
        : null;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.mobilityOfferDetailTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.xxl + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          Row(
            children: [
              Icon(
                _offerServiceTypeIcon(offer.serviceType),
                color: colors.accentForeground,
                size: 28,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  offerServiceTypeLabel(l10n, offer.serviceType),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              if (remaining != null)
                _CountdownChip(remaining: remaining, l10n: l10n),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          NokiSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _RoutePoint(
                  icon: Icons.trip_origin,
                  label: l10n.missionSectionPickup,
                  address: offer.pickupAddressSnapshot,
                ),
                const SizedBox(height: AppSpacing.md),
                _RoutePoint(
                  icon: Icons.place_outlined,
                  label: l10n.missionSectionDropoff,
                  address: offer.dropoffAddressSnapshot,
                ),
                if (offer.estimatedFare != null) ...[
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    l10n.mobilityEstimatedFareLabel,
                    style: Theme.of(context).textTheme.labelSmall
                        ?.copyWith(color: colors.textMuted),
                  ),
                  Text(
                    '${offer.estimatedFare!.amount} ${offer.estimatedFare!.currencyCode}',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ],
                if (offer.driverNetAmount != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  _KeyValueRow(
                    label: l10n.mobilityDriverNetLabel,
                    value:
                        '${offer.driverNetAmount} ${offer.estimatedFare?.currencyCode ?? ''}',
                    valueColor: colors.success,
                  ),
                ],
                if (offer.platformCommissionAmount != null)
                  _KeyValueRow(
                    label: l10n.mobilityCommissionLabel,
                    value:
                        '${offer.platformCommissionAmount} ${offer.estimatedFare?.currencyCode ?? ''}',
                    valueColor: colors.textMuted,
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          NokiSurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (distanceToPickupKm != null)
                  _KeyValueRow(
                    label: l10n.mobilityDistanceToPickupLabel,
                    value: '${distanceToPickupKm.toStringAsFixed(1)} km',
                  ),
                if (offer.estimatedRoadDistanceKm != null)
                  _KeyValueRow(
                    label: l10n.mobilityTripDistanceLabel,
                    value:
                        '${offer.estimatedRoadDistanceKm!.toStringAsFixed(1)} km',
                  ),
                if (offer.estimatedDurationMinutes != null)
                  _KeyValueRow(
                    label: l10n.mobilityEtaLabel,
                    value: '${offer.estimatedDurationMinutes} min',
                  ),
                if (offer.paymentMethod != null)
                  _KeyValueRow(
                    label: l10n.mobilityPaymentMethodLabel,
                    value:
                        offer.paymentMethod ==
                            DriverMobilityOfferDtoPaymentMethod.mobileMoney
                        ? l10n.mobilityPaymentMethodMobileMoney
                        : l10n.mobilityPaymentMethodCash,
                  ),
              ],
            ),
          ),
          if (offer.cargoSummary != null) ...[
            const SizedBox(height: AppSpacing.lg),
            CargoSummaryCard(cargo: offer.cargoSummary!),
          ],
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: (_accepting || _declining || expired)
                      ? null
                      : _confirmAndDecline,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colors.danger,
                    side: BorderSide(color: colors.danger),
                  ),
                  child: _declining
                      ? SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.danger,
                          ),
                        )
                      : Text(l10n.mobilityRefuseOfferCta),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: (_accepting || _declining || expired)
                      ? null
                      : _accept,
                  child: _accepting
                      ? SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.actionPrimaryInk,
                          ),
                        )
                      : Text(l10n.mobilityAcceptOfferCta),
                ),
              ),
            ],
          ),
          if (_failure != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(
              localizeFailure(context, _failure!),
              style: TextStyle(color: colors.danger),
            ),
          ],
        ],
      ),
    );
  }
}

class _CountdownChip extends StatelessWidget {
  const _CountdownChip({required this.remaining, required this.l10n});

  final Duration remaining;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = context.nokiColors;
    final expired = remaining.isNegative;
    final seconds = remaining.inSeconds.clamp(0, 999);
    final label = expired
        ? l10n.mobilityOfferExpiredLabel
        : '${l10n.mobilityOfferExpiresInLabel} ${seconds}s';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: expired ? colors.dangerSurface : colors.warningSurface,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: expired ? colors.danger : colors.warning,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _KeyValueRow extends StatelessWidget {
  const _KeyValueRow({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.nokiColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: colors.textMuted),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: valueColor ?? colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _RoutePoint extends StatelessWidget {
  const _RoutePoint({
    required this.icon,
    required this.label,
    required this.address,
  });

  final IconData icon;
  final String label;
  final String address;

  @override
  Widget build(BuildContext context) {
    final colors = context.nokiColors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: colors.textMuted),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: colors.textMuted),
              ),
              Text(address, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
