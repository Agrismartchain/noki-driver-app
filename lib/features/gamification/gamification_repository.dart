import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/api_providers.dart';
import '../../core/api/driver_api_client.dart';
import '../../core/api/generated/driver_gamification_models.generated.dart';
import '../driver_context/driver_context_repository.dart';

/// Own-scoped read of the driver's gamification summary (goals progress,
/// badges, level) -- every figure is computed server-side from real
/// Mobility/rating data (see noki-api's DriverGamificationService).
class GamificationRepository {
  GamificationRepository(this._client);

  final DriverApiClient _client;

  Future<DriverGamificationSummaryDto> summary(DriverScope scope) {
    return _client.gamificationSummary(
      organizationId: scope.organizationId,
      countryCode: scope.countryCode,
    );
  }
}

final gamificationRepositoryProvider = Provider<GamificationRepository>((
  ref,
) {
  return GamificationRepository(ref.watch(driverApiClientProvider));
});

final gamificationSummaryProvider = FutureProvider.autoDispose
    .family<DriverGamificationSummaryDto, DriverScope>(
      (ref, scope) => ref.watch(gamificationRepositoryProvider).summary(scope),
    );
