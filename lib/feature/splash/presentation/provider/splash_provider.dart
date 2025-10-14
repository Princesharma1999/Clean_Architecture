import 'package:flutter_architecture/core/utils/app_logger.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'splash_state.dart';
import '../../../auth/presentation/provider/auth_provider.dart';

class SplashNotifier extends StateNotifier<SplashState> {
  final Ref ref;

  SplashNotifier(this.ref) : super(const SplashState()) {
    _checkAuthentication();
  }

  Future<void> _checkAuthentication() async {
    appLog.info("CheckAuthentication called");
    state = state.copyWith(status: SplashStatus.loading);

    // Simulate a delay for splash animation or async checks
    await Future.delayed(const Duration(seconds: 2));

    // Example: check if user is logged in via AuthProvider
    final authState = ref.read(authProvider);

    if (authState.loginResponse?.isSuccess==true) {
      state = state.copyWith(status: SplashStatus.authenticated);
    } else {
      state = state.copyWith(status: SplashStatus.unauthenticated);
    }
  }
}

final splashProvider = StateNotifierProvider<SplashNotifier, SplashState>(
      (ref) => SplashNotifier(ref),
);
