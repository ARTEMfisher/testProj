import 'package:test_proj/features/paywall/domain/repositories/paywall_repository.dart';


class CheckSubscriptionUseCase {
  final PaywallRepository repository;

  CheckSubscriptionUseCase(this.repository);

  Future<bool> call() {
    return repository.hasSubscription();
  }
}