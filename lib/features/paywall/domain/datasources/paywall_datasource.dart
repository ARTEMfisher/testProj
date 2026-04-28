abstract class PaywallDataSource {

  Future<bool> hasSubscription();

  Future<void> saveSubscription();

}