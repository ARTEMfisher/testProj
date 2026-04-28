import 'package:test_proj/features/paywall/domain/repositories/paywall_repository.dart';

class BuySubscriptionUseCase {
  final PaywallRepository repository;

  BuySubscriptionUseCase(this.repository);

  Future<void> call() {
    return repository.buySubscription();
  }
}