part of 'paywall_bloc.dart';

enum PaywallStatus {
  initial,
  checking,
  notSubscribed,
  loading,
  purchased,
  alreadySubscribed,
  failure,
}

class PaywallState {
  final SubscriptionPlan selectedPlan;
  final PaywallStatus status;
  final String? errorMessage;

  const PaywallState({
    required this.selectedPlan,
    required this.status,
    this.errorMessage,
  });

  factory PaywallState.initial() {
    return const PaywallState(
      selectedPlan: SubscriptionPlan.year,
      status: PaywallStatus.initial,
    );
  }

  PaywallState copyWith({
    SubscriptionPlan? selectedPlan,
    PaywallStatus? status,
    String? errorMessage,
  }) {
    return PaywallState(
      selectedPlan: selectedPlan ?? this.selectedPlan,
      status: status ?? this.status,
      errorMessage: errorMessage,
    );
  }
}