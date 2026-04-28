import 'package:test_proj/core/storage/local_storage.dart';
import 'package:test_proj/features/paywall/domain/datasources/paywall_datasource.dart';



class PaywallDataSourceImpl implements PaywallDataSource {
  final LocalStorage localStorage;

  PaywallDataSourceImpl(this.localStorage);

  static const _subscriptionKey = 'has_subscription';

  @override
  Future<bool> hasSubscription() async {
    return localStorage.getBool(_subscriptionKey) ?? false;
  }

  @override
  Future<void> saveSubscription() {
    return localStorage.setBool(_subscriptionKey, true);
  }
}