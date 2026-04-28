import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_proj/features/main_page/presentation/pages/main_screen.dart';

import 'package:test_proj/features/paywall/domain/usecases/buy_subscription_usecase.dart';
import 'package:test_proj/features/paywall/domain/usecases/check_subscription_usecase.dart';
import 'package:test_proj/features/paywall/presentation/bloc/paywall_bloc.dart';
import 'package:test_proj/features/paywall/presentation/pages/paywall_screen.dart';

class OnboardingScreen extends StatefulWidget {
  final CheckSubscriptionUseCase checkSubscriptionUseCase;
  final BuySubscriptionUseCase buySubscriptionUseCase;

  const OnboardingScreen({
    super.key,
    required this.checkSubscriptionUseCase,
    required this.buySubscriptionUseCase,
  });

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final TextEditingController _controller = TextEditingController();

  bool get _hasText => _controller.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();

    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _openPaywall(BuildContext context) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) {
          return BlocProvider(
            create: (_) => PaywallBloc(
              checkSubscriptionUseCase: widget.checkSubscriptionUseCase,
              buySubscriptionUseCase: widget.buySubscriptionUseCase,
            )..add(PaywallStarted()),
            child: const PaywallPage(),
          );
        },
      ),
    );

    if (!context.mounted) return;

    if (result == true) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => MainScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 32),
              Image.asset(
                'assets/fbi.png',
                height: 180,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),
              const Text(
                'Добро пожаловать в слив секретных файлов ФБР',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 40),
              TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: 'Введите пароль',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
              const Spacer(),
              if (_hasText)
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      _openPaywall(context);
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Продолжить',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

