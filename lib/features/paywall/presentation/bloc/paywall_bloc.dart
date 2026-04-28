import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_proj/features/paywall/domain/usecases/buy_subscription_usecase.dart';
import 'package:test_proj/features/paywall/domain/usecases/check_subscription_usecase.dart';


part 'paywall_event.dart';
part 'paywall_state.dart';

class PaywallBloc extends Bloc<PaywallEvent, PaywallState> {
  final CheckSubscriptionUseCase checkSubscriptionUseCase;
  final BuySubscriptionUseCase buySubscriptionUseCase;

  PaywallBloc({
    required this.checkSubscriptionUseCase,
    required this.buySubscriptionUseCase,
  }) : super(PaywallState.initial()) {
    on<PaywallStarted>(_onStarted);
    on<PaywallPlanSelected>(_onPlanSelected);
    on<PaywallContinuePressed>(_onContinuePressed);
  }

  Future<void> _onStarted(
      PaywallStarted event,
      Emitter<PaywallState> emit,
      ) async {
    emit(state.copyWith(status: PaywallStatus.checking));

    final hasSubscription = await checkSubscriptionUseCase();

    if (hasSubscription) {
      emit(state.copyWith(status: PaywallStatus.alreadySubscribed));
    } else {
      emit(state.copyWith(status: PaywallStatus.notSubscribed));
    }
  }

  void _onPlanSelected(
      PaywallPlanSelected event,
      Emitter<PaywallState> emit,
      ) {
    emit(
      state.copyWith(
        selectedPlan: event.plan,
        status: PaywallStatus.notSubscribed,
      ),
    );
  }

  Future<void> _onContinuePressed(
      PaywallContinuePressed event,
      Emitter<PaywallState> emit,
      ) async {
    emit(state.copyWith(status: PaywallStatus.loading));

    try {
      await Future.delayed(const Duration(seconds: 1));

      await buySubscriptionUseCase();

      emit(state.copyWith(status: PaywallStatus.purchased));
    } catch (_) {
      emit(
        state.copyWith(
          status: PaywallStatus.failure,
          errorMessage: 'Не удалось оформить подписку',
        ),
      );
    }
  }
}