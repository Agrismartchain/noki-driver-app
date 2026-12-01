import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api/generated/driver_gamification_models.generated.dart';
import '../../core/errors/app_failure.dart';
import '../../core/errors/error_view.dart';
import '../../core/i18n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/ui/noki_finance.dart';
import '../../core/ui/noki_ui.dart';
import '../driver_context/driver_context_repository.dart';
import 'gamification_repository.dart';

/// Objectifs/badges/niveaux screen (gamification mission, 2026-12-01).
///
/// Every number here comes straight from `DriverGamificationSummaryDto` --
/// computed server-side from real Mobility/rating data. This screen does not
/// invent, round, or recompute anything: it only formats and lays out
/// already-correct figures.
class GoalsScreen extends ConsumerWidget {
  const GoalsScreen({super.key, required this.scope});

  final DriverScope scope;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final async = ref.watch(gamificationSummaryProvider(scope));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.goalsTitle)),
      body: async.when(
        loading: () => const LoadingView(),
        error: (error, _) => ErrorView(
          failure: error is AppFailure
              ? error
              : const AppFailure(AppFailureType.unknown),
          onRetry: () => ref.invalidate(gamificationSummaryProvider(scope)),
        ),
        data: (summary) => RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(gamificationSummaryProvider(scope));
            try {
              await ref.read(gamificationSummaryProvider(scope).future);
            } catch (_) {
              // AsyncValue.error renders the retry view above.
            }
          },
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.lg,
              AppSpacing.xxl + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              Text(
                l10n.goalsLevelSectionTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              _LevelCard(level: summary.level, l10n: l10n),
              const SizedBox(height: AppSpacing.xl),
              if (summary.goals.isEmpty)
                NokiSurfaceCard(
                  child: Text(
                    l10n.goalsNoGoalConfigured,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                )
              else
                ...summary.goals.map(
                  (goal) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: _GoalProgressCard(goal: goal, l10n: l10n),
                  ),
                ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                l10n.goalsBadgesSectionTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              if (summary.badges.isEmpty)
                NokiSurfaceCard(
                  child: Text(
                    l10n.goalsNoBadgesYet,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                )
              else
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: summary.badges
                      .map((badge) => _BadgeChip(badge: badge, l10n: l10n))
                      .toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// `num.clamp` returns `num`, not `double` -- [LinearProgressIndicator.value]
/// needs a real `double?`, so this converts explicitly instead of relying on
/// an implicit (and in Dart, invalid) num-to-double assignment.
double? _clampedRatio(num? ratio) {
  if (ratio == null) return null;
  final value = ratio.toDouble();
  if (value < 0) return 0;
  if (value > 1) return 1;
  return value;
}

String levelLabel(AppLocalizations l10n, DriverGamificationLevelCode code) {
  return switch (code) {
    DriverGamificationLevelCode.newDriver => l10n.levelNewDriver,
    DriverGamificationLevelCode.bronze => l10n.levelBronze,
    DriverGamificationLevelCode.silver => l10n.levelSilver,
    DriverGamificationLevelCode.gold => l10n.levelGold,
    DriverGamificationLevelCode.platinum => l10n.levelPlatinum,
    DriverGamificationLevelCode.champion => l10n.levelChampion,
    DriverGamificationLevelCode.unknown => l10n.levelNewDriver,
  };
}

IconData _levelIcon(DriverGamificationLevelCode code) {
  return switch (code) {
    DriverGamificationLevelCode.newDriver => Icons.emoji_people_outlined,
    DriverGamificationLevelCode.bronze => Icons.military_tech_outlined,
    DriverGamificationLevelCode.silver => Icons.military_tech_outlined,
    DriverGamificationLevelCode.gold => Icons.military_tech,
    DriverGamificationLevelCode.platinum => Icons.workspace_premium_outlined,
    DriverGamificationLevelCode.champion => Icons.workspace_premium,
    DriverGamificationLevelCode.unknown => Icons.emoji_people_outlined,
  };
}

String badgeLabel(AppLocalizations l10n, DriverGamificationBadgeCode code) {
  return switch (code) {
    DriverGamificationBadgeCode.punctuality => l10n.badgePunctuality,
    DriverGamificationBadgeCode.satisfaction => l10n.badgeSatisfaction,
    DriverGamificationBadgeCode.responsibleDriving =>
      l10n.badgeResponsibleDriving,
    DriverGamificationBadgeCode.reliability => l10n.badgeReliability,
    DriverGamificationBadgeCode.unknown => l10n.badgeReliability,
  };
}

class _LevelCard extends StatelessWidget {
  const _LevelCard({required this.level, required this.l10n});

  final DriverGamificationLevelDto level;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = context.nokiColors;
    return NokiSurfaceCard(
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: colors.actionPrimarySubtle,
              shape: BoxShape.circle,
            ),
            child: Icon(
              _levelIcon(level.code),
              color: colors.actionPrimaryInk,
              size: 28,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  levelLabel(l10n, level.code),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  level.nextLevelCode == null
                      ? l10n.goalsMaxLevelReached
                      : l10n.goalsRidesToNextLevelLabel(
                          '${level.ridesToNextLevel ?? 0}',
                        ),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalProgressCard extends StatelessWidget {
  const _GoalProgressCard({required this.goal, required this.l10n});

  final DriverGamificationGoalProgressDto goal;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = context.nokiColors;
    final periodLabel = goal.period == DriverGamificationGoalPeriod.weekly
        ? l10n.goalsWeeklyGoalLabel
        : l10n.goalsDailyGoalLabel;

    return NokiSurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(periodLabel, style: Theme.of(context).textTheme.titleSmall),
          if (goal.targetEarningsAmount != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.goalsEarningsProgressLabel,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.textMuted),
                ),
                Text(
                  '${formatNokiMoney(goal.progressEarningsAmount, currencyCode: goal.currencyCode)} / ${formatNokiMoney(goal.targetEarningsAmount!, currencyCode: goal.currencyCode)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: _clampedRatio(goal.earningsProgressRatio),
                minHeight: 8,
                backgroundColor: colors.surfaceSubtle,
                color: colors.actionPrimary,
              ),
            ),
          ],
          if (goal.targetRidesCount != null) ...[
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.goalsRidesProgressLabel,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.textMuted),
                ),
                Text(
                  '${goal.progressRidesCount} / ${goal.targetRidesCount}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 4),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: _clampedRatio(goal.ridesProgressRatio),
                minHeight: 8,
                backgroundColor: colors.surfaceSubtle,
                color: colors.actionPrimary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({required this.badge, required this.l10n});

  final DriverGamificationBadgeAwardDto badge;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = context.nokiColors;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: colors.actionPrimarySubtle,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified_outlined, size: 16, color: colors.actionPrimaryInk),
          const SizedBox(width: AppSpacing.xs),
          Text(
            badgeLabel(l10n, badge.code),
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colors.actionPrimaryInk,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
