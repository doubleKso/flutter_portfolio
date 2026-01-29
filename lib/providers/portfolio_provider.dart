import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

@immutable
class PortfolioState {
  final bool isLoading;
  final String currentSection;
  final String? errorMessage;

  const PortfolioState({
    this.isLoading = false,
    this.currentSection = 'About Me',
    this.errorMessage,
  });

  PortfolioState copyWith({
    bool? isLoading,
    String? currentSection,
    String? errorMessage,
    bool clearError = false,
  }) {
    return PortfolioState(
      isLoading: isLoading ?? this.isLoading,
      currentSection: currentSection ?? this.currentSection,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class PortfolioController extends Notifier<PortfolioState> {
  @override
  PortfolioState build() {
    return const PortfolioState(isLoading: true);
  }

  void load() {
    state = state.copyWith(isLoading: true, clearError: true);
    state = state.copyWith(isLoading: false, currentSection: 'About Me');
  }

  void navigateToSection(String section) {
    if (state.isLoading) {
      return;
    }
    state = state.copyWith(currentSection: section);
  }

  void setError(String message) {
    state = state.copyWith(isLoading: false, errorMessage: message);
  }
}

final portfolioProvider = NotifierProvider<PortfolioController, PortfolioState>(
  PortfolioController.new,
);