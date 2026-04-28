import 'package:test_proj/features/paywall/domain/datasources/paywall_datasource.dart';
import 'package:test_proj/features/paywall/domain/repositories/paywall_repository.dart';

class PaywallRepositoryImpl implements PaywallRepository {
  final PaywallDataSource localDataSource;

  PaywallRepositoryImpl(this.localDataSource);

  @override
  Future<bool> hasSubscription() {
    return localDataSource.hasSubscription();
  }

  @override
  Future<void> buySubscription() {
    return localDataSource.saveSubscription();
  }
}