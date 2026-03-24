import 'package:flutter_riverpod/flutter_riverpod.dart';

final appFlowControllerProvider =
    StateNotifierProvider<AppFlowController, AppFlowState>((ref) {
      return AppFlowController();
    });

class AppFlowState {
  const AppFlowState({required this.hasCompletedOnboarding});

  final bool hasCompletedOnboarding;

  AppFlowState copyWith({bool? hasCompletedOnboarding}) {
    return AppFlowState(
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
    );
  }
}

class AppFlowController extends StateNotifier<AppFlowState> {
  AppFlowController()
    : super(const AppFlowState(hasCompletedOnboarding: false));

  void completeOnboarding() {
    state = state.copyWith(hasCompletedOnboarding: true);
  }
}
