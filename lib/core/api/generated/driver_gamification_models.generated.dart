// Driver gamification mission (2026-12-01). Hand-authored to mirror
// noki-api's src/modules/driver/dto/driver-gamification.dto.ts exactly --
// the endpoint (`GET /v1/driver/gamification/summary`) is new and not yet in
// a committed OpenAPI snapshot for this client, so these models are typed by
// hand rather than regenerated, same pattern as the rest of
// driver_models.generated.dart.

enum DriverGamificationGoalPeriod {
  daily,
  weekly,
  unknown;

  static DriverGamificationGoalPeriod fromJson(String value) {
    switch (value) {
      case "DAILY":
        return DriverGamificationGoalPeriod.daily;
      case "WEEKLY":
        return DriverGamificationGoalPeriod.weekly;
      default:
        return DriverGamificationGoalPeriod.unknown;
    }
  }
}

enum DriverGamificationBadgeCode {
  punctuality,
  satisfaction,
  responsibleDriving,
  reliability,
  unknown;

  static DriverGamificationBadgeCode fromJson(String value) {
    switch (value) {
      case "PUNCTUALITY":
        return DriverGamificationBadgeCode.punctuality;
      case "SATISFACTION":
        return DriverGamificationBadgeCode.satisfaction;
      case "RESPONSIBLE_DRIVING":
        return DriverGamificationBadgeCode.responsibleDriving;
      case "RELIABILITY":
        return DriverGamificationBadgeCode.reliability;
      default:
        return DriverGamificationBadgeCode.unknown;
    }
  }
}

enum DriverGamificationLevelCode {
  newDriver,
  bronze,
  silver,
  gold,
  platinum,
  champion,
  unknown;

  static DriverGamificationLevelCode fromJson(String? value) {
    switch (value) {
      case "NEW_DRIVER":
        return DriverGamificationLevelCode.newDriver;
      case "BRONZE":
        return DriverGamificationLevelCode.bronze;
      case "SILVER":
        return DriverGamificationLevelCode.silver;
      case "GOLD":
        return DriverGamificationLevelCode.gold;
      case "PLATINUM":
        return DriverGamificationLevelCode.platinum;
      case "CHAMPION":
        return DriverGamificationLevelCode.champion;
      default:
        return DriverGamificationLevelCode.unknown;
    }
  }
}

class DriverGamificationGoalProgressDto {
  const DriverGamificationGoalProgressDto({
    required this.period,
    required this.currencyCode,
    required this.targetEarningsAmount,
    required this.targetRidesCount,
    required this.progressEarningsAmount,
    required this.progressRidesCount,
    required this.earningsProgressRatio,
    required this.ridesProgressRatio,
  });

  final DriverGamificationGoalPeriod period;
  final String currencyCode;
  final String? targetEarningsAmount;
  final int? targetRidesCount;
  final String progressEarningsAmount;
  final int progressRidesCount;
  final num? earningsProgressRatio;
  final num? ridesProgressRatio;

  factory DriverGamificationGoalProgressDto.fromJson(Map<String, dynamic> json) {
    return DriverGamificationGoalProgressDto(
      period: DriverGamificationGoalPeriod.fromJson(json["period"] as String),
      currencyCode: json["currencyCode"] as String,
      targetEarningsAmount: json["targetEarningsAmount"] as String?,
      targetRidesCount: (json["targetRidesCount"] as num?)?.toInt(),
      progressEarningsAmount: json["progressEarningsAmount"] as String,
      progressRidesCount: (json["progressRidesCount"] as num).toInt(),
      earningsProgressRatio: json["earningsProgressRatio"] as num?,
      ridesProgressRatio: json["ridesProgressRatio"] as num?,
    );
  }
}

class DriverGamificationLevelDto {
  const DriverGamificationLevelDto({
    required this.code,
    required this.lifetimeCompletedRides,
    required this.nextLevelCode,
    required this.ridesToNextLevel,
  });

  final DriverGamificationLevelCode code;
  final int lifetimeCompletedRides;
  final DriverGamificationLevelCode? nextLevelCode;
  final int? ridesToNextLevel;

  factory DriverGamificationLevelDto.fromJson(Map<String, dynamic> json) {
    return DriverGamificationLevelDto(
      code: DriverGamificationLevelCode.fromJson(json["code"] as String?),
      lifetimeCompletedRides: (json["lifetimeCompletedRides"] as num).toInt(),
      nextLevelCode: json["nextLevelCode"] == null
          ? null
          : DriverGamificationLevelCode.fromJson(json["nextLevelCode"] as String?),
      ridesToNextLevel: (json["ridesToNextLevel"] as num?)?.toInt(),
    );
  }
}

class DriverGamificationBadgeAwardDto {
  const DriverGamificationBadgeAwardDto({
    required this.code,
    required this.periodKey,
    required this.evidenceValue,
    required this.awardedAt,
  });

  final DriverGamificationBadgeCode code;
  final String periodKey;
  final num evidenceValue;
  final String awardedAt;

  factory DriverGamificationBadgeAwardDto.fromJson(Map<String, dynamic> json) {
    return DriverGamificationBadgeAwardDto(
      code: DriverGamificationBadgeCode.fromJson(json["code"] as String),
      periodKey: json["periodKey"] as String,
      evidenceValue: json["evidenceValue"] as num,
      awardedAt: json["awardedAt"] as String,
    );
  }
}

class DriverGamificationSummaryDto {
  const DriverGamificationSummaryDto({
    required this.ridesCompletedToday,
    required this.ridesCompletedWeek,
    required this.grossRevenueTodayAmount,
    required this.currencyCode,
    required this.ratingAverage,
    required this.ratingCount,
    required this.goals,
    required this.level,
    required this.badges,
  });

  final int ridesCompletedToday;
  final int ridesCompletedWeek;
  final String grossRevenueTodayAmount;
  final String currencyCode;
  final num? ratingAverage;
  final int ratingCount;
  final List<DriverGamificationGoalProgressDto> goals;
  final DriverGamificationLevelDto level;
  final List<DriverGamificationBadgeAwardDto> badges;

  factory DriverGamificationSummaryDto.fromJson(Map<String, dynamic> json) {
    return DriverGamificationSummaryDto(
      ridesCompletedToday: (json["ridesCompletedToday"] as num).toInt(),
      ridesCompletedWeek: (json["ridesCompletedWeek"] as num).toInt(),
      grossRevenueTodayAmount: json["grossRevenueTodayAmount"] as String,
      currencyCode: json["currencyCode"] as String,
      ratingAverage: json["ratingAverage"] as num?,
      ratingCount: (json["ratingCount"] as num).toInt(),
      goals: (json["goals"] as List<dynamic>)
          .map((e) => DriverGamificationGoalProgressDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      level: DriverGamificationLevelDto.fromJson(json["level"] as Map<String, dynamic>),
      badges: (json["badges"] as List<dynamic>)
          .map((e) => DriverGamificationBadgeAwardDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
