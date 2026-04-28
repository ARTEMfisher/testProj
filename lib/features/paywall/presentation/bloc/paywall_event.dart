part of 'paywall_bloc.dart';

enum SubscriptionPlan {
  month,
  year,
}

sealed class PaywallEvent {}

class PaywallStarted extends PaywallEvent {}

class PaywallPlanSelected extends PaywallEvent {
  final SubscriptionPlan plan;

  PaywallPlanSelected(this.plan);
}

class PaywallContinuePressed extends PaywallEvent {}