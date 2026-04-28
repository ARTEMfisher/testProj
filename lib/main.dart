import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:test_proj/core/storage/shared_prefs_storage.dart';
import 'package:test_proj/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:test_proj/features/paywall/data/datasource/paywall_datasource_impl.dart';
import 'package:test_proj/features/paywall/data/repositories/paywall_repository_impl.dart';
import 'package:test_proj/features/paywall/domain/usecases/buy_subscription_usecase.dart';
import 'package:test_proj/features/paywall/domain/usecases/check_subscription_usecase.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  final localStorage = SharedPrefsStorage(prefs);

  final paywallDataSource = PaywallDataSourceImpl(
    localStorage,
  );

  final paywallRepo = PaywallRepositoryImpl(
    paywallDataSource,
  );

  final checkSubscriptionUseCase = CheckSubscriptionUseCase(
    paywallRepo,
  );

  final buySubscriptionUseCase = BuySubscriptionUseCase(
    paywallRepo,
  );

  runApp(
    MyApp(
      checkSubscriptionUseCase: checkSubscriptionUseCase,
      buySubscriptionUseCase: buySubscriptionUseCase,
    ),
  );
}

class MyApp extends StatelessWidget {
  final CheckSubscriptionUseCase checkSubscriptionUseCase;
  final BuySubscriptionUseCase buySubscriptionUseCase;

  const MyApp({
    super.key,
    required this.checkSubscriptionUseCase,
    required this.buySubscriptionUseCase,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      home: OnboardingScreen(
        checkSubscriptionUseCase: checkSubscriptionUseCase,
        buySubscriptionUseCase: buySubscriptionUseCase,
      ),
    );
  }
}