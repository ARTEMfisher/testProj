abstract class PaywallRepository {
  Future<bool> hasSubscription();
  Future<void> buySubscription();
}