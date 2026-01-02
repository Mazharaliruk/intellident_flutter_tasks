import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../routes/app_routes.dart';

/// Controller for managing onboarding flow
class OnboardingController extends GetxController {
  // Page controller for onboarding pages
  final pageController = PageController();
  
  // Storage instance
  final _storage = GetStorage();
  
  // Storage key for onboarding completion
  static const String _onboardingKey = 'hasSeenOnboarding';
  
  // Current page index
  final RxInt currentPage = 0.obs;
  
  // Onboarding data
  final List<OnboardingPage> pages = [
    OnboardingPage(
      title: 'Welcome to IntelliDent AI',
      description:
          'Your personal dental health assistant powered by artificial intelligence',
      icon: '🦷',
      color: const Color(0xFF2196F3),
    ),
    OnboardingPage(
      title: 'Smart Dental Tips',
      description:
          'Get personalized dental care tips and reminders to maintain healthy teeth',
      icon: '💡',
      color: const Color(0xFF4CAF50),
    ),
    OnboardingPage(
      title: 'Track Your Progress',
      description:
          'Monitor your dental health journey and achieve your oral care goals',
      icon: '📊',
      color: const Color(0xFFFF9800),
    ),
  ];
  
  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
  
  /// Navigate to next page
  void nextPage() {
    if (currentPage.value < pages.length - 1) {
      currentPage.value++;
      pageController.animateToPage(
        currentPage.value,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      completeOnboarding();
    }
  }
  
  /// Skip onboarding
  void skipOnboarding() {
    completeOnboarding();
  }
  
  /// Mark onboarding as complete and navigate to dental tips
  void completeOnboarding() {
    _storage.write(_onboardingKey, true);
    Get.offAllNamed(AppRoutes.dentalTips);
  }
  
  /// Check if user has seen onboarding
  static bool hasSeenOnboarding() {
    final storage = GetStorage();
    return storage.read(_onboardingKey) ?? false;
  }
  
  /// Update current page from PageView
  void onPageChanged(int index) {
    currentPage.value = index;
  }
}

/// Model class for onboarding page data
class OnboardingPage {
  final String title;
  final String description;
  final String icon;
  final Color color;
  
  OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}
