import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_model.freezed.dart';
part 'subscription_model.g.dart';

/// Subscription tiers
enum SubscriptionTier {
  free,
  basic,
  premium,
  enterprise,
}

/// Subscription status
enum SubscriptionStatus {
  active,
  expired,
  cancelled,
  trial,
}

/// User subscription model
@freezed
class SubscriptionModel with _$SubscriptionModel {
  const factory SubscriptionModel({
    required String id,
    required String userId,
    required SubscriptionTier tier,
    required SubscriptionStatus status,
    DateTime? startDate,
    DateTime? endDate,
    @Default(false) bool autoRenew,
    @Default({}) Map<String, bool> featureFlags,
  }) = _SubscriptionModel;

  factory SubscriptionModel.fromJson(Map<String, dynamic> json) => _$SubscriptionModelFromJson(json);
}

/// Feature gating based on subscription
extension SubscriptionFeatures on SubscriptionModel {
  /// All safety features are always free
  bool get hasRealTimeAlerts => true;
  bool get hasOfflineOperation => true;
  bool get hasTripSummary => true;
  
  /// Premium features require paid subscription
  bool get hasLiveView => tier != SubscriptionTier.free;
  bool get hasCloudAnalytics => tier != SubscriptionTier.free;
  bool get hasFullHistoryExport => tier != SubscriptionTier.free;
  bool get hasMultiDeviceSupport => tier == SubscriptionTier.premium || tier == SubscriptionTier.enterprise;
  
  /// Enterprise features
  bool get hasFleetManagement => tier == SubscriptionTier.enterprise;
  bool get hasApiAccess => tier == SubscriptionTier.enterprise;
}
